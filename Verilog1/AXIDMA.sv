module AXIDMA(
  input          clock,
  input          reset,
  input          io_m_axi_mm2s_aclk,
  output         io_ctrl_aw_ready,
  input          io_ctrl_aw_valid,
  input  [9:0]   io_ctrl_aw_bits_addr,
  input  [1:0]   io_ctrl_aw_bits_burst,
  input  [3:0]   io_ctrl_aw_bits_cache,
  input          io_ctrl_aw_bits_lock,
  input  [2:0]   io_ctrl_aw_bits_prot,
  input  [3:0]   io_ctrl_aw_bits_qos,
  input  [3:0]   io_ctrl_aw_bits_region,
  input  [2:0]   io_ctrl_aw_bits_size,
  output         io_ctrl_ar_ready,
  input          io_ctrl_ar_valid,
  input  [9:0]   io_ctrl_ar_bits_addr,
  input  [1:0]   io_ctrl_ar_bits_burst,
  input  [3:0]   io_ctrl_ar_bits_cache,
  input          io_ctrl_ar_bits_lock,
  input  [2:0]   io_ctrl_ar_bits_prot,
  input  [3:0]   io_ctrl_ar_bits_qos,
  input  [3:0]   io_ctrl_ar_bits_region,
  input  [2:0]   io_ctrl_ar_bits_size,
  output         io_ctrl_w_ready,
  input          io_ctrl_w_valid,
  input  [31:0]  io_ctrl_w_bits_data,
  input          io_ctrl_w_bits_last,
  input  [3:0]   io_ctrl_w_bits_strb,
  input          io_ctrl_r_ready,
  output         io_ctrl_r_valid,
  output [31:0]  io_ctrl_r_bits_data,
  output         io_ctrl_r_bits_last,
  output [1:0]   io_ctrl_r_bits_resp,
  input          io_ctrl_b_ready,
  output         io_ctrl_b_valid,
  output [1:0]   io_ctrl_b_bits_resp,
  input          io_mem_rd_ar_ready,
  output         io_mem_rd_ar_valid,
  output [63:0]  io_mem_rd_ar_bits_addr,
  output [7:0]   io_mem_rd_ar_bits_len,
  output [2:0]   io_mem_rd_ar_bits_size,
  output [1:0]   io_mem_rd_ar_bits_burst,
  output         io_mem_rd_ar_bits_lock,
  output [3:0]   io_mem_rd_ar_bits_cache,
  output [2:0]   io_mem_rd_ar_bits_prot,
  output         io_mem_rd_r_ready,
  input          io_mem_rd_r_valid,
  input  [127:0] io_mem_rd_r_bits_data,
  input  [1:0]   io_mem_rd_r_bits_resp,
  input          io_mem_rd_r_bits_last,
  input          io_stream_ready,
  output         io_stream_valid,
  output [127:0] io_stream_bits_data,
  output [15:0]  io_stream_bits_keep,
  output         io_stream_bits_last,
  output         io_irq
);
  wire  dma_ip_s_axi_lite_aclk; // @[AXIDMA.scala 138:22]
  wire  dma_ip_m_axi_mm2s_aclk; // @[AXIDMA.scala 138:22]
  wire  dma_ip_axi_resetn; // @[AXIDMA.scala 138:22]
  wire  dma_ip_s_axi_lite_awvalid; // @[AXIDMA.scala 138:22]
  wire  dma_ip_s_axi_lite_awready; // @[AXIDMA.scala 138:22]
  wire [9:0] dma_ip_s_axi_lite_awaddr; // @[AXIDMA.scala 138:22]
  wire  dma_ip_s_axi_lite_wvalid; // @[AXIDMA.scala 138:22]
  wire  dma_ip_s_axi_lite_wready; // @[AXIDMA.scala 138:22]
  wire [31:0] dma_ip_s_axi_lite_wdata; // @[AXIDMA.scala 138:22]
  wire [1:0] dma_ip_s_axi_lite_bresp; // @[AXIDMA.scala 138:22]
  wire  dma_ip_s_axi_lite_bvalid; // @[AXIDMA.scala 138:22]
  wire  dma_ip_s_axi_lite_bready; // @[AXIDMA.scala 138:22]
  wire  dma_ip_s_axi_lite_arvalid; // @[AXIDMA.scala 138:22]
  wire  dma_ip_s_axi_lite_arready; // @[AXIDMA.scala 138:22]
  wire [9:0] dma_ip_s_axi_lite_araddr; // @[AXIDMA.scala 138:22]
  wire  dma_ip_s_axi_lite_rvalid; // @[AXIDMA.scala 138:22]
  wire  dma_ip_s_axi_lite_rready; // @[AXIDMA.scala 138:22]
  wire [31:0] dma_ip_s_axi_lite_rdata; // @[AXIDMA.scala 138:22]
  wire [1:0] dma_ip_s_axi_lite_rresp; // @[AXIDMA.scala 138:22]
  wire [63:0] dma_ip_m_axi_mm2s_araddr; // @[AXIDMA.scala 138:22]
  wire [7:0] dma_ip_m_axi_mm2s_arlen; // @[AXIDMA.scala 138:22]
  wire [2:0] dma_ip_m_axi_mm2s_arsize; // @[AXIDMA.scala 138:22]
  wire [1:0] dma_ip_m_axi_mm2s_arburst; // @[AXIDMA.scala 138:22]
  wire [2:0] dma_ip_m_axi_mm2s_arprot; // @[AXIDMA.scala 138:22]
  wire [3:0] dma_ip_m_axi_mm2s_arcache; // @[AXIDMA.scala 138:22]
  wire  dma_ip_m_axi_mm2s_arvalid; // @[AXIDMA.scala 138:22]
  wire  dma_ip_m_axi_mm2s_arready; // @[AXIDMA.scala 138:22]
  wire [127:0] dma_ip_m_axi_mm2s_rdata; // @[AXIDMA.scala 138:22]
  wire [1:0] dma_ip_m_axi_mm2s_rresp; // @[AXIDMA.scala 138:22]
  wire  dma_ip_m_axi_mm2s_rlast; // @[AXIDMA.scala 138:22]
  wire  dma_ip_m_axi_mm2s_rvalid; // @[AXIDMA.scala 138:22]
  wire  dma_ip_m_axi_mm2s_rready; // @[AXIDMA.scala 138:22]
  wire [127:0] dma_ip_m_axis_mm2s_tdata; // @[AXIDMA.scala 138:22]
  wire [15:0] dma_ip_m_axis_mm2s_tkeep; // @[AXIDMA.scala 138:22]
  wire  dma_ip_m_axis_mm2s_tvalid; // @[AXIDMA.scala 138:22]
  wire  dma_ip_m_axis_mm2s_tready; // @[AXIDMA.scala 138:22]
  wire  dma_ip_m_axis_mm2s_tlast; // @[AXIDMA.scala 138:22]
  wire  dma_ip_mm2s_introut; // @[AXIDMA.scala 138:22]
  axi_dma_0 #(.c_addr_width(64), .c_m_axis_mm2s_tdata_width(128), .c_m_axi_mm2s_data_width(128)) dma_ip ( // @[AXIDMA.scala 138:22]
    .s_axi_lite_aclk(dma_ip_s_axi_lite_aclk),
    .m_axi_mm2s_aclk(dma_ip_m_axi_mm2s_aclk),
    .axi_resetn(dma_ip_axi_resetn),
    .s_axi_lite_awvalid(dma_ip_s_axi_lite_awvalid),
    .s_axi_lite_awready(dma_ip_s_axi_lite_awready),
    .s_axi_lite_awaddr(dma_ip_s_axi_lite_awaddr),
    .s_axi_lite_wvalid(dma_ip_s_axi_lite_wvalid),
    .s_axi_lite_wready(dma_ip_s_axi_lite_wready),
    .s_axi_lite_wdata(dma_ip_s_axi_lite_wdata),
    .s_axi_lite_bresp(dma_ip_s_axi_lite_bresp),
    .s_axi_lite_bvalid(dma_ip_s_axi_lite_bvalid),
    .s_axi_lite_bready(dma_ip_s_axi_lite_bready),
    .s_axi_lite_arvalid(dma_ip_s_axi_lite_arvalid),
    .s_axi_lite_arready(dma_ip_s_axi_lite_arready),
    .s_axi_lite_araddr(dma_ip_s_axi_lite_araddr),
    .s_axi_lite_rvalid(dma_ip_s_axi_lite_rvalid),
    .s_axi_lite_rready(dma_ip_s_axi_lite_rready),
    .s_axi_lite_rdata(dma_ip_s_axi_lite_rdata),
    .s_axi_lite_rresp(dma_ip_s_axi_lite_rresp),
    .m_axi_mm2s_araddr(dma_ip_m_axi_mm2s_araddr),
    .m_axi_mm2s_arlen(dma_ip_m_axi_mm2s_arlen),
    .m_axi_mm2s_arsize(dma_ip_m_axi_mm2s_arsize),
    .m_axi_mm2s_arburst(dma_ip_m_axi_mm2s_arburst),
    .m_axi_mm2s_arprot(dma_ip_m_axi_mm2s_arprot),
    .m_axi_mm2s_arcache(dma_ip_m_axi_mm2s_arcache),
    .m_axi_mm2s_arvalid(dma_ip_m_axi_mm2s_arvalid),
    .m_axi_mm2s_arready(dma_ip_m_axi_mm2s_arready),
    .m_axi_mm2s_rdata(dma_ip_m_axi_mm2s_rdata),
    .m_axi_mm2s_rresp(dma_ip_m_axi_mm2s_rresp),
    .m_axi_mm2s_rlast(dma_ip_m_axi_mm2s_rlast),
    .m_axi_mm2s_rvalid(dma_ip_m_axi_mm2s_rvalid),
    .m_axi_mm2s_rready(dma_ip_m_axi_mm2s_rready),
    .m_axis_mm2s_tdata(dma_ip_m_axis_mm2s_tdata),
    .m_axis_mm2s_tkeep(dma_ip_m_axis_mm2s_tkeep),
    .m_axis_mm2s_tvalid(dma_ip_m_axis_mm2s_tvalid),
    .m_axis_mm2s_tready(dma_ip_m_axis_mm2s_tready),
    .m_axis_mm2s_tlast(dma_ip_m_axis_mm2s_tlast),
    .mm2s_introut(dma_ip_mm2s_introut)
  );
  assign io_ctrl_aw_ready = dma_ip_s_axi_lite_awready; // @[AXIDMA.scala 146:20]
  assign io_ctrl_ar_ready = dma_ip_s_axi_lite_arready; // @[AXIDMA.scala 161:20]
  assign io_ctrl_w_ready = dma_ip_s_axi_lite_wready; // @[AXIDMA.scala 150:19]
  assign io_ctrl_r_valid = dma_ip_s_axi_lite_rvalid; // @[AXIDMA.scala 163:19]
  assign io_ctrl_r_bits_data = dma_ip_s_axi_lite_rdata; // @[AXIDMA.scala 164:23]
  assign io_ctrl_r_bits_last = 1'h1; // @[AXIDMA.scala 170:23]
  assign io_ctrl_r_bits_resp = dma_ip_s_axi_lite_rresp; // @[AXIDMA.scala 165:23]
  assign io_ctrl_b_valid = dma_ip_s_axi_lite_bvalid; // @[AXIDMA.scala 152:19]
  assign io_ctrl_b_bits_resp = dma_ip_s_axi_lite_bresp; // @[AXIDMA.scala 153:23]
  assign io_mem_rd_ar_valid = dma_ip_m_axi_mm2s_arvalid; // @[AXIDMA.scala 172:22]
  assign io_mem_rd_ar_bits_addr = dma_ip_m_axi_mm2s_araddr; // @[AXIDMA.scala 173:26]
  assign io_mem_rd_ar_bits_len = dma_ip_m_axi_mm2s_arlen; // @[AXIDMA.scala 174:25]
  assign io_mem_rd_ar_bits_size = dma_ip_m_axi_mm2s_arsize; // @[AXIDMA.scala 175:26]
  assign io_mem_rd_ar_bits_burst = dma_ip_m_axi_mm2s_arburst; // @[AXIDMA.scala 176:27]
  assign io_mem_rd_ar_bits_lock = 1'h0; // @[AXIDMA.scala 179:26]
  assign io_mem_rd_ar_bits_cache = dma_ip_m_axi_mm2s_arcache; // @[AXIDMA.scala 178:27]
  assign io_mem_rd_ar_bits_prot = dma_ip_m_axi_mm2s_arprot; // @[AXIDMA.scala 177:26]
  assign io_mem_rd_r_ready = dma_ip_m_axi_mm2s_rready; // @[AXIDMA.scala 186:21]
  assign io_stream_valid = dma_ip_m_axis_mm2s_tvalid; // @[AXIDMA.scala 188:19]
  assign io_stream_bits_data = dma_ip_m_axis_mm2s_tdata; // @[AXIDMA.scala 189:23]
  assign io_stream_bits_keep = dma_ip_m_axis_mm2s_tkeep; // @[AXIDMA.scala 190:23]
  assign io_stream_bits_last = dma_ip_m_axis_mm2s_tlast; // @[AXIDMA.scala 191:23]
  assign io_irq = dma_ip_mm2s_introut; // @[AXIDMA.scala 194:10]
  assign dma_ip_s_axi_lite_aclk = clock; // @[AXIDMA.scala 140:29]
  assign dma_ip_m_axi_mm2s_aclk = io_m_axi_mm2s_aclk; // @[AXIDMA.scala 141:29]
  assign dma_ip_axi_resetn = ~reset; // @[AXIDMA.scala 142:27]
  assign dma_ip_s_axi_lite_awvalid = io_ctrl_aw_valid; // @[AXIDMA.scala 144:32]
  assign dma_ip_s_axi_lite_awaddr = io_ctrl_aw_bits_addr; // @[AXIDMA.scala 145:31]
  assign dma_ip_s_axi_lite_wvalid = io_ctrl_w_valid; // @[AXIDMA.scala 148:31]
  assign dma_ip_s_axi_lite_wdata = io_ctrl_w_bits_data; // @[AXIDMA.scala 149:30]
  assign dma_ip_s_axi_lite_bready = io_ctrl_b_ready; // @[AXIDMA.scala 154:31]
  assign dma_ip_s_axi_lite_arvalid = io_ctrl_ar_valid; // @[AXIDMA.scala 159:32]
  assign dma_ip_s_axi_lite_araddr = io_ctrl_ar_bits_addr; // @[AXIDMA.scala 160:31]
  assign dma_ip_s_axi_lite_rready = io_ctrl_r_ready; // @[AXIDMA.scala 166:31]
  assign dma_ip_m_axi_mm2s_arready = io_mem_rd_ar_ready; // @[AXIDMA.scala 180:32]
  assign dma_ip_m_axi_mm2s_rdata = io_mem_rd_r_bits_data; // @[AXIDMA.scala 183:30]
  assign dma_ip_m_axi_mm2s_rresp = io_mem_rd_r_bits_resp; // @[AXIDMA.scala 184:30]
  assign dma_ip_m_axi_mm2s_rlast = io_mem_rd_r_bits_last; // @[AXIDMA.scala 185:30]
  assign dma_ip_m_axi_mm2s_rvalid = io_mem_rd_r_valid; // @[AXIDMA.scala 182:31]
  assign dma_ip_m_axis_mm2s_tready = io_stream_ready; // @[AXIDMA.scala 192:32]
endmodule
