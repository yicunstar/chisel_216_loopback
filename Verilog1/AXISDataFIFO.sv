module AXISDataFIFO(
  input          clock,
  input          reset,
  input          io_s_aclk,
  input          io_m_aclk,
  input          io_resetn,
  output         io_s_axis_ready,
  input          io_s_axis_valid,
  input  [127:0] io_s_axis_bits_tdata,
  input  [15:0]  io_s_axis_bits_tkeep,
  input          io_s_axis_bits_tlast,
  input          io_m_axis_ready,
  output         io_m_axis_valid,
  output [127:0] io_m_axis_bits_tdata,
  output [15:0]  io_m_axis_bits_tkeep,
  output         io_m_axis_bits_tlast
);
  wire  fifo_ip_s_axis_aclk; // @[AXIStreamFIFO.scala 79:23]
  wire  fifo_ip_s_axis_aresetn; // @[AXIStreamFIFO.scala 79:23]
  wire  fifo_ip_s_axis_tvalid; // @[AXIStreamFIFO.scala 79:23]
  wire  fifo_ip_s_axis_tready; // @[AXIStreamFIFO.scala 79:23]
  wire [127:0] fifo_ip_s_axis_tdata; // @[AXIStreamFIFO.scala 79:23]
  wire [15:0] fifo_ip_s_axis_tkeep; // @[AXIStreamFIFO.scala 79:23]
  wire  fifo_ip_s_axis_tlast; // @[AXIStreamFIFO.scala 79:23]
  wire  fifo_ip_m_axis_aclk; // @[AXIStreamFIFO.scala 79:23]
  wire  fifo_ip_m_axis_tvalid; // @[AXIStreamFIFO.scala 79:23]
  wire  fifo_ip_m_axis_tready; // @[AXIStreamFIFO.scala 79:23]
  wire [127:0] fifo_ip_m_axis_tdata; // @[AXIStreamFIFO.scala 79:23]
  wire [15:0] fifo_ip_m_axis_tkeep; // @[AXIStreamFIFO.scala 79:23]
  wire  fifo_ip_m_axis_tlast; // @[AXIStreamFIFO.scala 79:23]
  axis_data_fifo_0 fifo_ip ( // @[AXIStreamFIFO.scala 79:23]
    .s_axis_aclk(fifo_ip_s_axis_aclk),
    .s_axis_aresetn(fifo_ip_s_axis_aresetn),
    .s_axis_tvalid(fifo_ip_s_axis_tvalid),
    .s_axis_tready(fifo_ip_s_axis_tready),
    .s_axis_tdata(fifo_ip_s_axis_tdata),
    .s_axis_tkeep(fifo_ip_s_axis_tkeep),
    .s_axis_tlast(fifo_ip_s_axis_tlast),
    .m_axis_aclk(fifo_ip_m_axis_aclk),
    .m_axis_tvalid(fifo_ip_m_axis_tvalid),
    .m_axis_tready(fifo_ip_m_axis_tready),
    .m_axis_tdata(fifo_ip_m_axis_tdata),
    .m_axis_tkeep(fifo_ip_m_axis_tkeep),
    .m_axis_tlast(fifo_ip_m_axis_tlast)
  );
  assign io_s_axis_ready = fifo_ip_s_axis_tready; // @[AXIStreamFIFO.scala 94:19]
  assign io_m_axis_valid = fifo_ip_m_axis_tvalid; // @[AXIStreamFIFO.scala 96:19]
  assign io_m_axis_bits_tdata = fifo_ip_m_axis_tdata; // @[AXIStreamFIFO.scala 97:24]
  assign io_m_axis_bits_tkeep = fifo_ip_m_axis_tkeep; // @[AXIStreamFIFO.scala 98:24]
  assign io_m_axis_bits_tlast = fifo_ip_m_axis_tlast; // @[AXIStreamFIFO.scala 99:24]
  assign fifo_ip_s_axis_aclk = io_s_aclk; // @[AXIStreamFIFO.scala 81:26]
  assign fifo_ip_s_axis_aresetn = io_resetn; // @[AXIStreamFIFO.scala 82:29]
  assign fifo_ip_s_axis_tvalid = io_s_axis_valid; // @[AXIStreamFIFO.scala 90:28]
  assign fifo_ip_s_axis_tdata = io_s_axis_bits_tdata; // @[AXIStreamFIFO.scala 91:27]
  assign fifo_ip_s_axis_tkeep = io_s_axis_bits_tkeep; // @[AXIStreamFIFO.scala 92:27]
  assign fifo_ip_s_axis_tlast = io_s_axis_bits_tlast; // @[AXIStreamFIFO.scala 93:27]
  assign fifo_ip_m_axis_aclk = io_m_aclk; // @[AXIStreamFIFO.scala 85:28]
  assign fifo_ip_m_axis_tready = io_m_axis_ready; // @[AXIStreamFIFO.scala 100:28]
endmodule
