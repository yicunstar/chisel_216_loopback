circuit AXIBRAM :
  extmodule axi_bram_ctrl_0 :
    input s_axi_aclk : Clock
    input s_axi_aresetn : UInt<1>
    input s_axi_awaddr : UInt<13>
    input s_axi_awlen : UInt<8>
    input s_axi_awsize : UInt<3>
    input s_axi_awburst : UInt<2>
    input s_axi_awlock : UInt<1>
    input s_axi_awcache : UInt<4>
    input s_axi_awprot : UInt<3>
    input s_axi_awvalid : UInt<1>
    output s_axi_awready : UInt<1>
    input s_axi_wdata : UInt<32>
    input s_axi_wstrb : UInt<4>
    input s_axi_wlast : UInt<1>
    input s_axi_wvalid : UInt<1>
    output s_axi_wready : UInt<1>
    output s_axi_bresp : UInt<2>
    output s_axi_bvalid : UInt<1>
    input s_axi_bready : UInt<1>
    input s_axi_araddr : UInt<13>
    input s_axi_arlen : UInt<8>
    input s_axi_arsize : UInt<3>
    input s_axi_arburst : UInt<2>
    input s_axi_arlock : UInt<1>
    input s_axi_arcache : UInt<4>
    input s_axi_arprot : UInt<3>
    input s_axi_arvalid : UInt<1>
    output s_axi_arready : UInt<1>
    output s_axi_rdata : UInt<32>
    output s_axi_rresp : UInt<2>
    output s_axi_rlast : UInt<1>
    output s_axi_rvalid : UInt<1>
    input s_axi_rready : UInt<1>
    output bram_clk_a : Clock
    output bram_rst_a : UInt<1>
    output bram_en_a : UInt<1>
    output bram_we_a : UInt<4>
    output bram_addr_a : UInt<13>
    output bram_wrdata_a : UInt<32>
    input bram_rddata_a : UInt<32>
    output bram_clk_b : Clock
    output bram_rst_b : UInt<1>
    output bram_en_b : UInt<1>
    output bram_we_b : UInt<4>
    output bram_addr_b : UInt<13>
    output bram_wrdata_b : UInt<32>
    input bram_rddata_b : UInt<32>
    defname = axi_bram_ctrl_0
    parameter C_S_AXI_ADDR_WIDTH = 13
    parameter C_S_AXI_DATA_WIDTH = 32

  extmodule blk_mem_gen_0 :
    input clka : Clock
    input rsta : UInt<1>
    input ena : UInt<1>
    input wea : UInt<4>
    input addra : UInt<32>
    input dina : UInt<32>
    output douta : UInt<32>
    input clkb : Clock
    input rstb : UInt<1>
    input enb : UInt<1>
    input web : UInt<4>
    input addrb : UInt<32>
    input dinb : UInt<32>
    output doutb : UInt<32>
    defname = blk_mem_gen_0

  module AXIBRAM :
    input clock : Clock
    input reset : UInt<1>
    output io : { flip axi : { aw : { flip ready : UInt<1>, valid : UInt<1>, bits : { addr : UInt<13>, burst : UInt<2>, cache : UInt<4>, id : UInt<0>, len : UInt<8>, lock : UInt<1>, prot : UInt<3>, qos : UInt<4>, region : UInt<4>, size : UInt<3>, user : UInt<0>}}, ar : { flip ready : UInt<1>, valid : UInt<1>, bits : { addr : UInt<13>, burst : UInt<2>, cache : UInt<4>, id : UInt<0>, len : UInt<8>, lock : UInt<1>, prot : UInt<3>, qos : UInt<4>, region : UInt<4>, size : UInt<3>, user : UInt<0>}}, w : { flip ready : UInt<1>, valid : UInt<1>, bits : { data : UInt<32>, user : UInt<0>, last : UInt<1>, strb : UInt<4>}}, flip r : { flip ready : UInt<1>, valid : UInt<1>, bits : { data : UInt<32>, user : UInt<0>, last : UInt<1>, resp : UInt<2>, id : UInt<0>}}, flip b : { flip ready : UInt<1>, valid : UInt<1>, bits : { id : UInt<0>, resp : UInt<2>, user : UInt<0>}}}}

    inst ctrl of axi_bram_ctrl_0 @[BRAM.scala 164:20]
    ctrl.bram_rddata_b is invalid
    ctrl.bram_wrdata_b is invalid
    ctrl.bram_addr_b is invalid
    ctrl.bram_we_b is invalid
    ctrl.bram_en_b is invalid
    ctrl.bram_rst_b is invalid
    ctrl.bram_clk_b is invalid
    ctrl.bram_rddata_a is invalid
    ctrl.bram_wrdata_a is invalid
    ctrl.bram_addr_a is invalid
    ctrl.bram_we_a is invalid
    ctrl.bram_en_a is invalid
    ctrl.bram_rst_a is invalid
    ctrl.bram_clk_a is invalid
    ctrl.s_axi_rready is invalid
    ctrl.s_axi_rvalid is invalid
    ctrl.s_axi_rlast is invalid
    ctrl.s_axi_rresp is invalid
    ctrl.s_axi_rdata is invalid
    ctrl.s_axi_arready is invalid
    ctrl.s_axi_arvalid is invalid
    ctrl.s_axi_arprot is invalid
    ctrl.s_axi_arcache is invalid
    ctrl.s_axi_arlock is invalid
    ctrl.s_axi_arburst is invalid
    ctrl.s_axi_arsize is invalid
    ctrl.s_axi_arlen is invalid
    ctrl.s_axi_araddr is invalid
    ctrl.s_axi_bready is invalid
    ctrl.s_axi_bvalid is invalid
    ctrl.s_axi_bresp is invalid
    ctrl.s_axi_wready is invalid
    ctrl.s_axi_wvalid is invalid
    ctrl.s_axi_wlast is invalid
    ctrl.s_axi_wstrb is invalid
    ctrl.s_axi_wdata is invalid
    ctrl.s_axi_awready is invalid
    ctrl.s_axi_awvalid is invalid
    ctrl.s_axi_awprot is invalid
    ctrl.s_axi_awcache is invalid
    ctrl.s_axi_awlock is invalid
    ctrl.s_axi_awburst is invalid
    ctrl.s_axi_awsize is invalid
    ctrl.s_axi_awlen is invalid
    ctrl.s_axi_awaddr is invalid
    ctrl.s_axi_aresetn is invalid
    ctrl.s_axi_aclk is invalid
    inst mem of blk_mem_gen_0 @[BRAM.scala 172:19]
    mem.doutb is invalid
    mem.dinb is invalid
    mem.addrb is invalid
    mem.web is invalid
    mem.enb is invalid
    mem.rstb is invalid
    mem.clkb is invalid
    mem.douta is invalid
    mem.dina is invalid
    mem.addra is invalid
    mem.wea is invalid
    mem.ena is invalid
    mem.rsta is invalid
    mem.clka is invalid
    ctrl.s_axi_aclk <= clock @[BRAM.scala 174:22]
    node _ctrl_io_s_axi_aresetn_T = bits(reset, 0, 0) @[BRAM.scala 175:35]
    node _ctrl_io_s_axi_aresetn_T_1 = eq(_ctrl_io_s_axi_aresetn_T, UInt<1>("h0")) @[BRAM.scala 175:28]
    ctrl.s_axi_aresetn <= _ctrl_io_s_axi_aresetn_T_1 @[BRAM.scala 175:25]
    ctrl.s_axi_awaddr <= io.axi.aw.bits.addr @[BRAM.scala 177:24]
    ctrl.s_axi_awlen <= io.axi.aw.bits.len @[BRAM.scala 178:23]
    ctrl.s_axi_awsize <= io.axi.aw.bits.size @[BRAM.scala 179:24]
    ctrl.s_axi_awburst <= io.axi.aw.bits.burst @[BRAM.scala 180:25]
    ctrl.s_axi_awlock <= io.axi.aw.bits.lock @[BRAM.scala 181:24]
    ctrl.s_axi_awcache <= io.axi.aw.bits.cache @[BRAM.scala 182:25]
    ctrl.s_axi_awprot <= io.axi.aw.bits.prot @[BRAM.scala 183:24]
    ctrl.s_axi_awvalid <= io.axi.aw.valid @[BRAM.scala 184:25]
    io.axi.aw.ready <= ctrl.s_axi_awready @[BRAM.scala 185:19]
    ctrl.s_axi_wdata <= io.axi.w.bits.data @[BRAM.scala 187:23]
    ctrl.s_axi_wstrb <= io.axi.w.bits.strb @[BRAM.scala 188:23]
    ctrl.s_axi_wlast <= io.axi.w.bits.last @[BRAM.scala 189:23]
    ctrl.s_axi_wvalid <= io.axi.w.valid @[BRAM.scala 190:24]
    io.axi.w.ready <= ctrl.s_axi_wready @[BRAM.scala 191:18]
    io.axi.b.bits.resp <= ctrl.s_axi_bresp @[BRAM.scala 193:22]
    io.axi.b.bits.id <= UInt<1>("h0") @[BRAM.scala 194:20]
    io.axi.b.bits.user <= UInt<1>("h0") @[BRAM.scala 195:22]
    io.axi.b.valid <= ctrl.s_axi_bvalid @[BRAM.scala 196:18]
    ctrl.s_axi_bready <= io.axi.b.ready @[BRAM.scala 197:24]
    ctrl.s_axi_araddr <= io.axi.ar.bits.addr @[BRAM.scala 199:24]
    ctrl.s_axi_arlen <= io.axi.ar.bits.len @[BRAM.scala 200:23]
    ctrl.s_axi_arsize <= io.axi.ar.bits.size @[BRAM.scala 201:24]
    ctrl.s_axi_arburst <= io.axi.ar.bits.burst @[BRAM.scala 202:25]
    ctrl.s_axi_arlock <= io.axi.ar.bits.lock @[BRAM.scala 203:24]
    ctrl.s_axi_arcache <= io.axi.ar.bits.cache @[BRAM.scala 204:25]
    ctrl.s_axi_arprot <= io.axi.ar.bits.prot @[BRAM.scala 205:24]
    ctrl.s_axi_arvalid <= io.axi.ar.valid @[BRAM.scala 206:25]
    io.axi.ar.ready <= ctrl.s_axi_arready @[BRAM.scala 207:19]
    io.axi.r.bits.data <= ctrl.s_axi_rdata @[BRAM.scala 209:22]
    io.axi.r.bits.resp <= ctrl.s_axi_rresp @[BRAM.scala 210:22]
    io.axi.r.bits.id <= UInt<1>("h0") @[BRAM.scala 211:20]
    io.axi.r.bits.last <= ctrl.s_axi_rlast @[BRAM.scala 212:22]
    io.axi.r.bits.user <= UInt<1>("h0") @[BRAM.scala 213:22]
    io.axi.r.valid <= ctrl.s_axi_rvalid @[BRAM.scala 214:18]
    ctrl.s_axi_rready <= io.axi.r.ready @[BRAM.scala 215:24]
    mem.clka <= ctrl.bram_clk_a @[BRAM.scala 217:15]
    mem.rsta <= ctrl.bram_rst_a @[BRAM.scala 218:15]
    mem.ena <= ctrl.bram_en_a @[BRAM.scala 219:14]
    mem.wea <= ctrl.bram_we_a @[BRAM.scala 220:14]
    mem.addra <= ctrl.bram_addr_a @[BRAM.scala 221:16]
    mem.dina <= ctrl.bram_wrdata_a @[BRAM.scala 222:15]
    ctrl.bram_rddata_a <= mem.douta @[BRAM.scala 223:25]
    mem.clkb <= ctrl.bram_clk_b @[BRAM.scala 225:15]
    mem.rstb <= ctrl.bram_rst_b @[BRAM.scala 226:15]
    mem.enb <= ctrl.bram_en_b @[BRAM.scala 227:14]
    mem.web <= ctrl.bram_we_b @[BRAM.scala 228:14]
    mem.addrb <= ctrl.bram_addr_b @[BRAM.scala 229:16]
    mem.dinb <= ctrl.bram_wrdata_b @[BRAM.scala 230:15]
    ctrl.bram_rddata_b <= mem.doutb @[BRAM.scala 231:25]

