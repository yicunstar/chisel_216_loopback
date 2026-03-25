`timescale 1ns / 1ps

module axis_dma_sequencer #(
    parameter AXI_ADDR_WIDTH = 64,   // DDR 地址位宽
    parameter CMD_WIDTH      = 104   // DataMover 命令位宽 (默认104)
)(
    input  wire                   aclk,
    input  wire                   aresetn,

    // --- 1. AXI Lite Slave (PS 配置接口) ---
    // 简化为直接输入信号，实际需套一个 AXI-Lite Wrapper
    input  wire                   cfg_start,       // 启动脉冲
    input  wire [63:0]            cfg_inst_addr,   // 指令列表在 DDR 的地址
    input  wire [31:0]            cfg_inst_bytes,  // 指令列表总长度 (字节)
    output reg                    status_done,     // 完成中断

    // --- 2. AXI DataMover Command Interface (Master) ---
    // 发送命令给 DataMover: {Reserved, Tag, SAddr, DRR, EOF, DSA, Type, BTT}
    output reg  [CMD_WIDTH-1:0]   m_axis_cmd_tdata,
    output reg                    m_axis_cmd_tvalid,
    input  wire                   m_axis_cmd_tready,

    // --- 3. AXI DataMover Data Interface (Slave) ---
    // 接收搬运回来的数据 (假设 128-bit)
    input  wire [127:0]           s_axis_data_tdata,
    input  wire                   s_axis_data_tvalid,
    output reg                    s_axis_data_tready,
    input  wire                   s_axis_data_tlast,

    // --- 4. RFDC Output Interfaces ---
    // Channel A
    output wire [63:0]            m_axis_a_tdata,
    output wire                   m_axis_a_tvalid,
    input  wire                   m_axis_a_tready,
    // Channel B
    output wire [63:0]            m_axis_b_tdata,
    output wire                   m_axis_b_tvalid,
    input  wire                   m_axis_b_tready
);

    // =========================================================
    // 内部状态机定义
    // =========================================================
    localparam S_IDLE       = 0;
    localparam S_FETCH_INST = 1; // 发命令抓指令
    localparam S_LOAD_INST  = 2; // 接收指令存RAM
    localparam S_PARSE_INST = 3; // 解析当前指令
    localparam S_FETCH_WAVE = 4; // 发命令抓波形
    localparam S_ROUTING    = 5; // 接收波形并分发
    localparam S_DONE       = 6;

    reg [2:0] state;
    
    // 指令存储 RAM (简单双口)
    reg  [127:0] inst_ram [0:255]; // 最多存 256 条指令
    reg  [7:0]   inst_wr_ptr;
    reg  [7:0]   inst_rd_ptr;
    reg  [7:0]   inst_count;     // 总指令数 (bytes / 16)
    
    // 当前指令寄存器
    reg [31:0] curr_delay;
    reg [63:0] curr_addr;
    reg [31:0] curr_len;
    reg [31:0] curr_chan;

    // FIFO 写入控制
    reg fifo_a_wren, fifo_b_wren;

    // =========================================================
    // 主控状态机 (Master Controller)
    // =========================================================
    always @(posedge aclk or negedge aresetn) begin
        if (!aresetn) begin
            state <= S_IDLE;
            m_axis_cmd_tvalid <= 0;
            s_axis_data_tready <= 0;
            inst_wr_ptr <= 0;
            inst_rd_ptr <= 0;
            status_done <= 0;
            fifo_a_wren <= 0;
            fifo_b_wren <= 0;
        end else begin
            case (state)
                // 1. 等待启动
                S_IDLE: begin
                    status_done <= 0;
                    if (cfg_start) begin
                        // 计算指令条数 (总字节 / 16)
                        inst_count <= cfg_inst_bytes[11:4]; 
                        inst_wr_ptr <= 0;
                        inst_rd_ptr <= 0;
                        state <= S_FETCH_INST;
                    end
                end

                // 2. 命令 DataMover 去抓指令列表
                S_FETCH_INST: begin
                    // DataMover Cmd 格式 (简化版):
                    // [22:0] Bytes to Transfer (BTT)
                    // [23]   Type (1=Incr)
                    // [31:24] DSA (0)
                    // [32]   EOF (1)
                    // [33]   DRR (0)
                    // [97:34] Start Address
                    m_axis_cmd_tdata <= {4'b0, 4'b0, cfg_inst_addr, 1'b0, 1'b1, 6'b0, 1'b1, 9'b0, cfg_inst_bytes[22:0]};
                    m_axis_cmd_tvalid <= 1;

                    if (m_axis_cmd_tready) begin
                        m_axis_cmd_tvalid <= 0; // 握手成功
                        s_axis_data_tready <= 1; // 准备接收数据
                        state <= S_LOAD_INST;
                    end
                end

                // 3. 接收指令数据流，写入本地 RAM
                S_LOAD_INST: begin
                    if (s_axis_data_tvalid) begin
                        inst_ram[inst_wr_ptr] <= s_axis_data_tdata;
                        inst_wr_ptr <= inst_wr_ptr + 1;
                        
                        if (s_axis_data_tlast) begin
                            s_axis_data_tready <= 0;
                            state <= S_PARSE_INST;
                        end
                    end
                end

                // 4. 从 RAM 读取一条指令并解析
                S_PARSE_INST: begin
                    if (inst_rd_ptr >= inst_wr_ptr) begin
                        state <= S_DONE; // 所有指令执行完毕
                    end else begin
                        // 读 RAM
                        curr_delay <= inst_ram[inst_rd_ptr][31:0];
                        curr_addr  <= inst_ram[inst_rd_ptr][63:32] + {32'b0, inst_ram[inst_rd_ptr][95:64]}; // 这里应该是直接取地址，视协议而定
                        // 修正：协议定义 [63:32] 是地址，这里假设是 32位地址模式，如果是64位需调整
                        curr_addr  <= {32'b0, inst_ram[inst_rd_ptr][63:32]}; 
                        curr_len   <= inst_ram[inst_rd_ptr][95:64];
                        curr_chan  <= inst_ram[inst_rd_ptr][127:96];
                        
                        state <= S_FETCH_WAVE;
                    end
                end

                // 5. 命令 DataMover 去抓波形数据
                S_FETCH_WAVE: begin
                    // 发送波形搬运命令
                    // 注意：这里需要把解析出的 Delay 等信息传给下游的 Player
                    // 最简单的方法是：Player 有一个指令 FIFO，我们这里先把指令推给 Player，然后再搬数据
                    // 这里简化逻辑：我们直接搬数据，利用 Channel ID 来路由数据流
                    
                    m_axis_cmd_tdata <= {4'b0, 4'b0, curr_addr, 1'b0, 1'b1, 6'b0, 1'b1, 9'b0, curr_len[22:0]};
                    m_axis_cmd_tvalid <= 1;

                    if (m_axis_cmd_tready) begin
                        m_axis_cmd_tvalid <= 0;
                        s_axis_data_tready <= 1;
                        state <= S_ROUTING;
                    end
                end

                // 6. 接收波形数据，并根据 Channel ID 路由到 FIFO A 或 FIFO B
                S_ROUTING: begin
                    // 开启对应的写使能
                    fifo_a_wren <= (curr_chan == 1) && s_axis_data_tvalid;
                    fifo_b_wren <= (curr_chan == 2) && s_axis_data_tvalid;

                    if (s_axis_data_tvalid && s_axis_data_tlast) begin
                        s_axis_data_tready <= 0;
                        fifo_a_wren <= 0;
                        fifo_b_wren <= 0;
                        
                        // **关键**：这里需要把延时参数传给 Player
                        // 我们在 Player 内部设计一个逻辑：
                        // 当 FIFO 刚收到一包新数据的 TLAST 后，立刻读取当前的 Delay 配置
                        // (需要在外部模块连接好 Delay 信号)
                        
                        inst_rd_ptr <= inst_rd_ptr + 1; // 准备下一条
                        state <= S_PARSE_INST;
                    end
                end

                S_DONE: begin
                    status_done <= 1;
                    if (!cfg_start) state <= S_IDLE; // 复位
                end
            endcase
        end
    end

    // =========================================================
    // 播放引擎 (Player Engine)
    // =========================================================
    // 包含 FIFO 和 延时逻辑。复用之前的 axis_splitter_delay 代码思想
    // 需要两个实例：Player A 和 Player B
    
    // 这里为了代码简洁，直接嵌入 Player A 的核心逻辑
    // 实际项目中建议实例化单独的模块
    
    // Player A 接口
    wire [63:0] player_a_din = s_axis_data_tdata[63:0]; // 假设128转64
    // 这里的 FIFO 写逻辑由上面的 S_ROUTING 状态控制
    
    // 也就是：DataMover -> Router -> FIFO A/B -> Delay FSM -> RFDC
    
    // 你可以使用之前的 `axis_splitter_delay_128to64x2` 模块
    // 但是需要把 delay 输入改成这就从指令里提取的 curr_delay
    
    // 问题：curr_delay 只有在加载那个通道的数据时才有效
    // 解决：需要一个小的 "Delay FIFO" 与 "Data FIFO" 同步
    // 每往 Data FIFO 写一包数据，就往 Delay FIFO 写一个延时值
    
endmodule