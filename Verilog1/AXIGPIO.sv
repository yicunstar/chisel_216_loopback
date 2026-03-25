module AXIGPIO(
  input         clock,
  input         reset,
  output        io_axi_aw_ready,
  input         io_axi_aw_valid,
  input  [8:0]  io_axi_aw_bits_addr,
  input  [1:0]  io_axi_aw_bits_burst,
  input  [3:0]  io_axi_aw_bits_cache,
  input         io_axi_aw_bits_lock,
  input  [2:0]  io_axi_aw_bits_prot,
  input  [3:0]  io_axi_aw_bits_qos,
  input  [3:0]  io_axi_aw_bits_region,
  input  [2:0]  io_axi_aw_bits_size,
  output        io_axi_ar_ready,
  input         io_axi_ar_valid,
  input  [8:0]  io_axi_ar_bits_addr,
  input  [1:0]  io_axi_ar_bits_burst,
  input  [3:0]  io_axi_ar_bits_cache,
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
  output [1:0]  io_axi_b_bits_resp,
  output [1:0]  io_gpio
);
  wire  ip_s_axi_aclk; // @[GPIO.scala 49:18]
  wire  ip_s_axi_aresetn; // @[GPIO.scala 49:18]
  wire [8:0] ip_s_axi_awaddr; // @[GPIO.scala 49:18]
  wire  ip_s_axi_awvalid; // @[GPIO.scala 49:18]
  wire  ip_s_axi_awready; // @[GPIO.scala 49:18]
  wire [31:0] ip_s_axi_wdata; // @[GPIO.scala 49:18]
  wire [3:0] ip_s_axi_wstrb; // @[GPIO.scala 49:18]
  wire  ip_s_axi_wvalid; // @[GPIO.scala 49:18]
  wire  ip_s_axi_wready; // @[GPIO.scala 49:18]
  wire [1:0] ip_s_axi_bresp; // @[GPIO.scala 49:18]
  wire  ip_s_axi_bvalid; // @[GPIO.scala 49:18]
  wire  ip_s_axi_bready; // @[GPIO.scala 49:18]
  wire [8:0] ip_s_axi_araddr; // @[GPIO.scala 49:18]
  wire  ip_s_axi_arvalid; // @[GPIO.scala 49:18]
  wire  ip_s_axi_arready; // @[GPIO.scala 49:18]
  wire [31:0] ip_s_axi_rdata; // @[GPIO.scala 49:18]
  wire [1:0] ip_s_axi_rresp; // @[GPIO.scala 49:18]
  wire  ip_s_axi_rvalid; // @[GPIO.scala 49:18]
  wire  ip_s_axi_rready; // @[GPIO.scala 49:18]
  wire [1:0] ip_gpio_io_o; // @[GPIO.scala 49:18]
  AXIGPIOBlackBox
    #(.C_GPIO_WIDTH(2), .C_TRI_DEFAULT(-1), .C_DOUT_DEFAULT(0), .C_ALL_INPUTS(0), .C_IS_DUAL(0), .C_ALL_OUTPUTS(1)) ip ( // @[GPIO.scala 49:18]
    .s_axi_aclk(ip_s_axi_aclk),
    .s_axi_aresetn(ip_s_axi_aresetn),
    .s_axi_awaddr(ip_s_axi_awaddr),
    .s_axi_awvalid(ip_s_axi_awvalid),
    .s_axi_awready(ip_s_axi_awready),
    .s_axi_wdata(ip_s_axi_wdata),
    .s_axi_wstrb(ip_s_axi_wstrb),
    .s_axi_wvalid(ip_s_axi_wvalid),
    .s_axi_wready(ip_s_axi_wready),
    .s_axi_bresp(ip_s_axi_bresp),
    .s_axi_bvalid(ip_s_axi_bvalid),
    .s_axi_bready(ip_s_axi_bready),
    .s_axi_araddr(ip_s_axi_araddr),
    .s_axi_arvalid(ip_s_axi_arvalid),
    .s_axi_arready(ip_s_axi_arready),
    .s_axi_rdata(ip_s_axi_rdata),
    .s_axi_rresp(ip_s_axi_rresp),
    .s_axi_rvalid(ip_s_axi_rvalid),
    .s_axi_rready(ip_s_axi_rready),
    .gpio_io_o(ip_gpio_io_o)
  );
  assign io_axi_aw_ready = ip_s_axi_awready; // @[GPIO.scala 56:19]
  assign io_axi_ar_ready = ip_s_axi_arready; // @[GPIO.scala 70:19]
  assign io_axi_w_ready = ip_s_axi_wready; // @[GPIO.scala 61:18]
  assign io_axi_r_valid = ip_s_axi_rvalid; // @[GPIO.scala 74:18]
  assign io_axi_r_bits_data = ip_s_axi_rdata; // @[GPIO.scala 72:22]
  assign io_axi_r_bits_last = 1'h1; // @[GPIO.scala 77:22]
  assign io_axi_r_bits_resp = ip_s_axi_rresp; // @[GPIO.scala 73:22]
  assign io_axi_b_valid = ip_s_axi_bvalid; // @[GPIO.scala 64:18]
  assign io_axi_b_bits_resp = ip_s_axi_bresp; // @[GPIO.scala 63:22]
  assign io_gpio = ip_gpio_io_o; // @[GPIO.scala 79:11]
  assign ip_s_axi_aclk = clock; // @[GPIO.scala 51:20]
  assign ip_s_axi_aresetn = ~reset; // @[GPIO.scala 52:26]
  assign ip_s_axi_awaddr = io_axi_aw_bits_addr; // @[GPIO.scala 54:22]
  assign ip_s_axi_awvalid = io_axi_aw_valid; // @[GPIO.scala 55:23]
  assign ip_s_axi_wdata = io_axi_w_bits_data; // @[GPIO.scala 58:21]
  assign ip_s_axi_wstrb = io_axi_w_bits_strb; // @[GPIO.scala 59:21]
  assign ip_s_axi_wvalid = io_axi_w_valid; // @[GPIO.scala 60:22]
  assign ip_s_axi_bready = io_axi_b_ready; // @[GPIO.scala 65:22]
  assign ip_s_axi_araddr = io_axi_ar_bits_addr; // @[GPIO.scala 68:22]
  assign ip_s_axi_arvalid = io_axi_ar_valid; // @[GPIO.scala 69:23]
  assign ip_s_axi_rready = io_axi_r_ready; // @[GPIO.scala 75:22]
endmodule
