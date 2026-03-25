module AXIBRAM(
  input         clock,
  input         reset,
  output        io_axi_aw_ready,
  input         io_axi_aw_valid,
  input  [12:0] io_axi_aw_bits_addr,
  input  [1:0]  io_axi_aw_bits_burst,
  input  [3:0]  io_axi_aw_bits_cache,
  input  [7:0]  io_axi_aw_bits_len,
  input         io_axi_aw_bits_lock,
  input  [2:0]  io_axi_aw_bits_prot,
  input  [3:0]  io_axi_aw_bits_qos,
  input  [3:0]  io_axi_aw_bits_region,
  input  [2:0]  io_axi_aw_bits_size,
  output        io_axi_ar_ready,
  input         io_axi_ar_valid,
  input  [12:0] io_axi_ar_bits_addr,
  input  [1:0]  io_axi_ar_bits_burst,
  input  [3:0]  io_axi_ar_bits_cache,
  input  [7:0]  io_axi_ar_bits_len,
  input         io_axi_ar_bits_lock,
  input  [2:0]  io_axi_ar_bits_prot,
  input  [3:0]  io_axi_ar_bits_qos,
  input  [3:0]  io_axi_ar_bits_region,
  input  [2:0]  io_axi_ar_bits_size,
  output        io_axi_w_ready,
  input         io_axi_w_valid,
  input  [31:0] io_axi_w_bits_data,
  input         io_axi_w_bits_last,
  input  [3:0]  io_axi_w_bits_strb,
  input         io_axi_r_ready,
  output        io_axi_r_valid,
  output [31:0] io_axi_r_bits_data,
  output        io_axi_r_bits_last,
  output [1:0]  io_axi_r_bits_resp,
  input         io_axi_b_ready,
  output        io_axi_b_valid,
  output [1:0]  io_axi_b_bits_resp
);
  wire  ctrl_s_axi_aclk; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_aresetn; // @[BRAM.scala 164:20]
  wire [12:0] ctrl_s_axi_awaddr; // @[BRAM.scala 164:20]
  wire [7:0] ctrl_s_axi_awlen; // @[BRAM.scala 164:20]
  wire [2:0] ctrl_s_axi_awsize; // @[BRAM.scala 164:20]
  wire [1:0] ctrl_s_axi_awburst; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_awlock; // @[BRAM.scala 164:20]
  wire [3:0] ctrl_s_axi_awcache; // @[BRAM.scala 164:20]
  wire [2:0] ctrl_s_axi_awprot; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_awvalid; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_awready; // @[BRAM.scala 164:20]
  wire [31:0] ctrl_s_axi_wdata; // @[BRAM.scala 164:20]
  wire [3:0] ctrl_s_axi_wstrb; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_wlast; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_wvalid; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_wready; // @[BRAM.scala 164:20]
  wire [1:0] ctrl_s_axi_bresp; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_bvalid; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_bready; // @[BRAM.scala 164:20]
  wire [12:0] ctrl_s_axi_araddr; // @[BRAM.scala 164:20]
  wire [7:0] ctrl_s_axi_arlen; // @[BRAM.scala 164:20]
  wire [2:0] ctrl_s_axi_arsize; // @[BRAM.scala 164:20]
  wire [1:0] ctrl_s_axi_arburst; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_arlock; // @[BRAM.scala 164:20]
  wire [3:0] ctrl_s_axi_arcache; // @[BRAM.scala 164:20]
  wire [2:0] ctrl_s_axi_arprot; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_arvalid; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_arready; // @[BRAM.scala 164:20]
  wire [31:0] ctrl_s_axi_rdata; // @[BRAM.scala 164:20]
  wire [1:0] ctrl_s_axi_rresp; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_rlast; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_rvalid; // @[BRAM.scala 164:20]
  wire  ctrl_s_axi_rready; // @[BRAM.scala 164:20]
  wire  ctrl_bram_clk_a; // @[BRAM.scala 164:20]
  wire  ctrl_bram_rst_a; // @[BRAM.scala 164:20]
  wire  ctrl_bram_en_a; // @[BRAM.scala 164:20]
  wire [3:0] ctrl_bram_we_a; // @[BRAM.scala 164:20]
  wire [12:0] ctrl_bram_addr_a; // @[BRAM.scala 164:20]
  wire [31:0] ctrl_bram_wrdata_a; // @[BRAM.scala 164:20]
  wire [31:0] ctrl_bram_rddata_a; // @[BRAM.scala 164:20]
  wire  ctrl_bram_clk_b; // @[BRAM.scala 164:20]
  wire  ctrl_bram_rst_b; // @[BRAM.scala 164:20]
  wire  ctrl_bram_en_b; // @[BRAM.scala 164:20]
  wire [3:0] ctrl_bram_we_b; // @[BRAM.scala 164:20]
  wire [12:0] ctrl_bram_addr_b; // @[BRAM.scala 164:20]
  wire [31:0] ctrl_bram_wrdata_b; // @[BRAM.scala 164:20]
  wire [31:0] ctrl_bram_rddata_b; // @[BRAM.scala 164:20]
  wire  mem_clka; // @[BRAM.scala 172:19]
  wire  mem_rsta; // @[BRAM.scala 172:19]
  wire  mem_ena; // @[BRAM.scala 172:19]
  wire [3:0] mem_wea; // @[BRAM.scala 172:19]
  wire [31:0] mem_addra; // @[BRAM.scala 172:19]
  wire [31:0] mem_dina; // @[BRAM.scala 172:19]
  wire [31:0] mem_douta; // @[BRAM.scala 172:19]
  wire  mem_clkb; // @[BRAM.scala 172:19]
  wire  mem_rstb; // @[BRAM.scala 172:19]
  wire  mem_enb; // @[BRAM.scala 172:19]
  wire [3:0] mem_web; // @[BRAM.scala 172:19]
  wire [31:0] mem_addrb; // @[BRAM.scala 172:19]
  wire [31:0] mem_dinb; // @[BRAM.scala 172:19]
  wire [31:0] mem_doutb; // @[BRAM.scala 172:19]
  axi_bram_ctrl_0 #(.C_S_AXI_ADDR_WIDTH(13), .C_S_AXI_DATA_WIDTH(32)) ctrl ( // @[BRAM.scala 164:20]
    .s_axi_aclk(ctrl_s_axi_aclk),
    .s_axi_aresetn(ctrl_s_axi_aresetn),
    .s_axi_awaddr(ctrl_s_axi_awaddr),
    .s_axi_awlen(ctrl_s_axi_awlen),
    .s_axi_awsize(ctrl_s_axi_awsize),
    .s_axi_awburst(ctrl_s_axi_awburst),
    .s_axi_awlock(ctrl_s_axi_awlock),
    .s_axi_awcache(ctrl_s_axi_awcache),
    .s_axi_awprot(ctrl_s_axi_awprot),
    .s_axi_awvalid(ctrl_s_axi_awvalid),
    .s_axi_awready(ctrl_s_axi_awready),
    .s_axi_wdata(ctrl_s_axi_wdata),
    .s_axi_wstrb(ctrl_s_axi_wstrb),
    .s_axi_wlast(ctrl_s_axi_wlast),
    .s_axi_wvalid(ctrl_s_axi_wvalid),
    .s_axi_wready(ctrl_s_axi_wready),
    .s_axi_bresp(ctrl_s_axi_bresp),
    .s_axi_bvalid(ctrl_s_axi_bvalid),
    .s_axi_bready(ctrl_s_axi_bready),
    .s_axi_araddr(ctrl_s_axi_araddr),
    .s_axi_arlen(ctrl_s_axi_arlen),
    .s_axi_arsize(ctrl_s_axi_arsize),
    .s_axi_arburst(ctrl_s_axi_arburst),
    .s_axi_arlock(ctrl_s_axi_arlock),
    .s_axi_arcache(ctrl_s_axi_arcache),
    .s_axi_arprot(ctrl_s_axi_arprot),
    .s_axi_arvalid(ctrl_s_axi_arvalid),
    .s_axi_arready(ctrl_s_axi_arready),
    .s_axi_rdata(ctrl_s_axi_rdata),
    .s_axi_rresp(ctrl_s_axi_rresp),
    .s_axi_rlast(ctrl_s_axi_rlast),
    .s_axi_rvalid(ctrl_s_axi_rvalid),
    .s_axi_rready(ctrl_s_axi_rready),
    .bram_clk_a(ctrl_bram_clk_a),
    .bram_rst_a(ctrl_bram_rst_a),
    .bram_en_a(ctrl_bram_en_a),
    .bram_we_a(ctrl_bram_we_a),
    .bram_addr_a(ctrl_bram_addr_a),
    .bram_wrdata_a(ctrl_bram_wrdata_a),
    .bram_rddata_a(ctrl_bram_rddata_a),
    .bram_clk_b(ctrl_bram_clk_b),
    .bram_rst_b(ctrl_bram_rst_b),
    .bram_en_b(ctrl_bram_en_b),
    .bram_we_b(ctrl_bram_we_b),
    .bram_addr_b(ctrl_bram_addr_b),
    .bram_wrdata_b(ctrl_bram_wrdata_b),
    .bram_rddata_b(ctrl_bram_rddata_b)
  );
  blk_mem_gen_0 mem ( // @[BRAM.scala 172:19]
    .clka(mem_clka),
    .rsta(mem_rsta),
    .ena(mem_ena),
    .wea(mem_wea),
    .addra(mem_addra),
    .dina(mem_dina),
    .douta(mem_douta),
    .clkb(mem_clkb),
    .rstb(mem_rstb),
    .enb(mem_enb),
    .web(mem_web),
    .addrb(mem_addrb),
    .dinb(mem_dinb),
    .doutb(mem_doutb)
  );
  assign io_axi_aw_ready = ctrl_s_axi_awready; // @[BRAM.scala 185:19]
  assign io_axi_ar_ready = ctrl_s_axi_arready; // @[BRAM.scala 207:19]
  assign io_axi_w_ready = ctrl_s_axi_wready; // @[BRAM.scala 191:18]
  assign io_axi_r_valid = ctrl_s_axi_rvalid; // @[BRAM.scala 214:18]
  assign io_axi_r_bits_data = ctrl_s_axi_rdata; // @[BRAM.scala 209:22]
  assign io_axi_r_bits_last = ctrl_s_axi_rlast; // @[BRAM.scala 212:22]
  assign io_axi_r_bits_resp = ctrl_s_axi_rresp; // @[BRAM.scala 210:22]
  assign io_axi_b_valid = ctrl_s_axi_bvalid; // @[BRAM.scala 196:18]
  assign io_axi_b_bits_resp = ctrl_s_axi_bresp; // @[BRAM.scala 193:22]
  assign ctrl_s_axi_aclk = clock; // @[BRAM.scala 174:22]
  assign ctrl_s_axi_aresetn = ~reset; // @[BRAM.scala 175:28]
  assign ctrl_s_axi_awaddr = io_axi_aw_bits_addr; // @[BRAM.scala 177:24]
  assign ctrl_s_axi_awlen = io_axi_aw_bits_len; // @[BRAM.scala 178:23]
  assign ctrl_s_axi_awsize = io_axi_aw_bits_size; // @[BRAM.scala 179:24]
  assign ctrl_s_axi_awburst = io_axi_aw_bits_burst; // @[BRAM.scala 180:25]
  assign ctrl_s_axi_awlock = io_axi_aw_bits_lock; // @[BRAM.scala 181:24]
  assign ctrl_s_axi_awcache = io_axi_aw_bits_cache; // @[BRAM.scala 182:25]
  assign ctrl_s_axi_awprot = io_axi_aw_bits_prot; // @[BRAM.scala 183:24]
  assign ctrl_s_axi_awvalid = io_axi_aw_valid; // @[BRAM.scala 184:25]
  assign ctrl_s_axi_wdata = io_axi_w_bits_data; // @[BRAM.scala 187:23]
  assign ctrl_s_axi_wstrb = io_axi_w_bits_strb; // @[BRAM.scala 188:23]
  assign ctrl_s_axi_wlast = io_axi_w_bits_last; // @[BRAM.scala 189:23]
  assign ctrl_s_axi_wvalid = io_axi_w_valid; // @[BRAM.scala 190:24]
  assign ctrl_s_axi_bready = io_axi_b_ready; // @[BRAM.scala 197:24]
  assign ctrl_s_axi_araddr = io_axi_ar_bits_addr; // @[BRAM.scala 199:24]
  assign ctrl_s_axi_arlen = io_axi_ar_bits_len; // @[BRAM.scala 200:23]
  assign ctrl_s_axi_arsize = io_axi_ar_bits_size; // @[BRAM.scala 201:24]
  assign ctrl_s_axi_arburst = io_axi_ar_bits_burst; // @[BRAM.scala 202:25]
  assign ctrl_s_axi_arlock = io_axi_ar_bits_lock; // @[BRAM.scala 203:24]
  assign ctrl_s_axi_arcache = io_axi_ar_bits_cache; // @[BRAM.scala 204:25]
  assign ctrl_s_axi_arprot = io_axi_ar_bits_prot; // @[BRAM.scala 205:24]
  assign ctrl_s_axi_arvalid = io_axi_ar_valid; // @[BRAM.scala 206:25]
  assign ctrl_s_axi_rready = io_axi_r_ready; // @[BRAM.scala 215:24]
  assign ctrl_bram_rddata_a = mem_douta; // @[BRAM.scala 223:25]
  assign ctrl_bram_rddata_b = mem_doutb; // @[BRAM.scala 231:25]
  assign mem_clka = ctrl_bram_clk_a; // @[BRAM.scala 217:15]
  assign mem_rsta = ctrl_bram_rst_a; // @[BRAM.scala 218:15]
  assign mem_ena = ctrl_bram_en_a; // @[BRAM.scala 219:14]
  assign mem_wea = ctrl_bram_we_a; // @[BRAM.scala 220:14]
  assign mem_addra = {{19'd0}, ctrl_bram_addr_a}; // @[BRAM.scala 221:16]
  assign mem_dina = ctrl_bram_wrdata_a; // @[BRAM.scala 222:15]
  assign mem_clkb = ctrl_bram_clk_b; // @[BRAM.scala 225:15]
  assign mem_rstb = ctrl_bram_rst_b; // @[BRAM.scala 226:15]
  assign mem_enb = ctrl_bram_en_b; // @[BRAM.scala 227:14]
  assign mem_web = ctrl_bram_we_b; // @[BRAM.scala 228:14]
  assign mem_addrb = {{19'd0}, ctrl_bram_addr_b}; // @[BRAM.scala 229:16]
  assign mem_dinb = ctrl_bram_wrdata_b; // @[BRAM.scala 230:15]
endmodule
