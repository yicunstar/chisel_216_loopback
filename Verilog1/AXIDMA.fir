circuit AXIDMA :
  extmodule axi_dma_0 :
    input s_axi_lite_aclk : Clock
    input m_axi_mm2s_aclk : Clock
    input axi_resetn : UInt<1>
    input s_axi_lite_awvalid : UInt<1>
    output s_axi_lite_awready : UInt<1>
    input s_axi_lite_awaddr : UInt<10>
    input s_axi_lite_wvalid : UInt<1>
    output s_axi_lite_wready : UInt<1>
    input s_axi_lite_wdata : UInt<32>
    output s_axi_lite_bresp : UInt<2>
    output s_axi_lite_bvalid : UInt<1>
    input s_axi_lite_bready : UInt<1>
    input s_axi_lite_arvalid : UInt<1>
    output s_axi_lite_arready : UInt<1>
    input s_axi_lite_araddr : UInt<10>
    output s_axi_lite_rvalid : UInt<1>
    input s_axi_lite_rready : UInt<1>
    output s_axi_lite_rdata : UInt<32>
    output s_axi_lite_rresp : UInt<2>
    output m_axi_mm2s_araddr : UInt<64>
    output m_axi_mm2s_arlen : UInt<8>
    output m_axi_mm2s_arsize : UInt<3>
    output m_axi_mm2s_arburst : UInt<2>
    output m_axi_mm2s_arprot : UInt<3>
    output m_axi_mm2s_arcache : UInt<4>
    output m_axi_mm2s_arvalid : UInt<1>
    input m_axi_mm2s_arready : UInt<1>
    input m_axi_mm2s_rdata : UInt<128>
    input m_axi_mm2s_rresp : UInt<2>
    input m_axi_mm2s_rlast : UInt<1>
    input m_axi_mm2s_rvalid : UInt<1>
    output m_axi_mm2s_rready : UInt<1>
    output m_axis_mm2s_tdata : UInt<128>
    output m_axis_mm2s_tkeep : UInt<16>
    output m_axis_mm2s_tvalid : UInt<1>
    input m_axis_mm2s_tready : UInt<1>
    output m_axis_mm2s_tlast : UInt<1>
    output mm2s_introut : UInt<1>
    defname = axi_dma_0
    parameter c_addr_width = 64
    parameter c_m_axis_mm2s_tdata_width = 128
    parameter c_m_axi_mm2s_data_width = 128

  module AXIDMA :
    input clock : Clock
    input reset : UInt<1>
    output io : { flip m_axi_mm2s_aclk : Clock, flip ctrl : { aw : { flip ready : UInt<1>, valid : UInt<1>, bits : { addr : UInt<10>, burst : UInt<2>, cache : UInt<4>, id : UInt<0>, len : UInt<0>, lock : UInt<1>, prot : UInt<3>, qos : UInt<4>, region : UInt<4>, size : UInt<3>, user : UInt<0>}}, ar : { flip ready : UInt<1>, valid : UInt<1>, bits : { addr : UInt<10>, burst : UInt<2>, cache : UInt<4>, id : UInt<0>, len : UInt<0>, lock : UInt<1>, prot : UInt<3>, qos : UInt<4>, region : UInt<4>, size : UInt<3>, user : UInt<0>}}, w : { flip ready : UInt<1>, valid : UInt<1>, bits : { data : UInt<32>, user : UInt<0>, last : UInt<1>, strb : UInt<4>}}, flip r : { flip ready : UInt<1>, valid : UInt<1>, bits : { data : UInt<32>, user : UInt<0>, last : UInt<1>, resp : UInt<2>, id : UInt<0>}}, flip b : { flip ready : UInt<1>, valid : UInt<1>, bits : { id : UInt<0>, resp : UInt<2>, user : UInt<0>}}}, mem_rd : { ar : { flip ready : UInt<1>, valid : UInt<1>, bits : { addr : UInt<64>, len : UInt<8>, size : UInt<3>, burst : UInt<2>, lock : UInt<1>, cache : UInt<4>, prot : UInt<3>}}, flip r : { flip ready : UInt<1>, valid : UInt<1>, bits : { data : UInt<128>, resp : UInt<2>, last : UInt<1>}}}, stream : { flip ready : UInt<1>, valid : UInt<1>, bits : { data : UInt<128>, keep : UInt<16>, last : UInt<1>}}, irq : UInt<1>}

    inst dma_ip of axi_dma_0 @[AXIDMA.scala 138:22]
    dma_ip.mm2s_introut is invalid
    dma_ip.m_axis_mm2s_tlast is invalid
    dma_ip.m_axis_mm2s_tready is invalid
    dma_ip.m_axis_mm2s_tvalid is invalid
    dma_ip.m_axis_mm2s_tkeep is invalid
    dma_ip.m_axis_mm2s_tdata is invalid
    dma_ip.m_axi_mm2s_rready is invalid
    dma_ip.m_axi_mm2s_rvalid is invalid
    dma_ip.m_axi_mm2s_rlast is invalid
    dma_ip.m_axi_mm2s_rresp is invalid
    dma_ip.m_axi_mm2s_rdata is invalid
    dma_ip.m_axi_mm2s_arready is invalid
    dma_ip.m_axi_mm2s_arvalid is invalid
    dma_ip.m_axi_mm2s_arcache is invalid
    dma_ip.m_axi_mm2s_arprot is invalid
    dma_ip.m_axi_mm2s_arburst is invalid
    dma_ip.m_axi_mm2s_arsize is invalid
    dma_ip.m_axi_mm2s_arlen is invalid
    dma_ip.m_axi_mm2s_araddr is invalid
    dma_ip.s_axi_lite_rresp is invalid
    dma_ip.s_axi_lite_rdata is invalid
    dma_ip.s_axi_lite_rready is invalid
    dma_ip.s_axi_lite_rvalid is invalid
    dma_ip.s_axi_lite_araddr is invalid
    dma_ip.s_axi_lite_arready is invalid
    dma_ip.s_axi_lite_arvalid is invalid
    dma_ip.s_axi_lite_bready is invalid
    dma_ip.s_axi_lite_bvalid is invalid
    dma_ip.s_axi_lite_bresp is invalid
    dma_ip.s_axi_lite_wdata is invalid
    dma_ip.s_axi_lite_wready is invalid
    dma_ip.s_axi_lite_wvalid is invalid
    dma_ip.s_axi_lite_awaddr is invalid
    dma_ip.s_axi_lite_awready is invalid
    dma_ip.s_axi_lite_awvalid is invalid
    dma_ip.axi_resetn is invalid
    dma_ip.m_axi_mm2s_aclk is invalid
    dma_ip.s_axi_lite_aclk is invalid
    dma_ip.s_axi_lite_aclk <= clock @[AXIDMA.scala 140:29]
    dma_ip.m_axi_mm2s_aclk <= io.m_axi_mm2s_aclk @[AXIDMA.scala 141:29]
    node _dma_ip_io_axi_resetn_T = bits(reset, 0, 0) @[AXIDMA.scala 142:34]
    node _dma_ip_io_axi_resetn_T_1 = eq(_dma_ip_io_axi_resetn_T, UInt<1>("h0")) @[AXIDMA.scala 142:27]
    dma_ip.axi_resetn <= _dma_ip_io_axi_resetn_T_1 @[AXIDMA.scala 142:24]
    dma_ip.s_axi_lite_awvalid <= io.ctrl.aw.valid @[AXIDMA.scala 144:32]
    dma_ip.s_axi_lite_awaddr <= io.ctrl.aw.bits.addr @[AXIDMA.scala 145:31]
    io.ctrl.aw.ready <= dma_ip.s_axi_lite_awready @[AXIDMA.scala 146:20]
    dma_ip.s_axi_lite_wvalid <= io.ctrl.w.valid @[AXIDMA.scala 148:31]
    dma_ip.s_axi_lite_wdata <= io.ctrl.w.bits.data @[AXIDMA.scala 149:30]
    io.ctrl.w.ready <= dma_ip.s_axi_lite_wready @[AXIDMA.scala 150:19]
    io.ctrl.b.valid <= dma_ip.s_axi_lite_bvalid @[AXIDMA.scala 152:19]
    io.ctrl.b.bits.resp <= dma_ip.s_axi_lite_bresp @[AXIDMA.scala 153:23]
    dma_ip.s_axi_lite_bready <= io.ctrl.b.ready @[AXIDMA.scala 154:31]
    io.ctrl.b.bits.id <= UInt<1>("h0") @[AXIDMA.scala 156:21]
    io.ctrl.b.bits.user <= UInt<1>("h0") @[AXIDMA.scala 157:23]
    dma_ip.s_axi_lite_arvalid <= io.ctrl.ar.valid @[AXIDMA.scala 159:32]
    dma_ip.s_axi_lite_araddr <= io.ctrl.ar.bits.addr @[AXIDMA.scala 160:31]
    io.ctrl.ar.ready <= dma_ip.s_axi_lite_arready @[AXIDMA.scala 161:20]
    io.ctrl.r.valid <= dma_ip.s_axi_lite_rvalid @[AXIDMA.scala 163:19]
    io.ctrl.r.bits.data <= dma_ip.s_axi_lite_rdata @[AXIDMA.scala 164:23]
    io.ctrl.r.bits.resp <= dma_ip.s_axi_lite_rresp @[AXIDMA.scala 165:23]
    dma_ip.s_axi_lite_rready <= io.ctrl.r.ready @[AXIDMA.scala 166:31]
    io.ctrl.r.bits.id <= UInt<1>("h0") @[AXIDMA.scala 168:21]
    io.ctrl.r.bits.user <= UInt<1>("h0") @[AXIDMA.scala 169:23]
    io.ctrl.r.bits.last <= UInt<1>("h1") @[AXIDMA.scala 170:23]
    io.mem_rd.ar.valid <= dma_ip.m_axi_mm2s_arvalid @[AXIDMA.scala 172:22]
    io.mem_rd.ar.bits.addr <= dma_ip.m_axi_mm2s_araddr @[AXIDMA.scala 173:26]
    io.mem_rd.ar.bits.len <= dma_ip.m_axi_mm2s_arlen @[AXIDMA.scala 174:25]
    io.mem_rd.ar.bits.size <= dma_ip.m_axi_mm2s_arsize @[AXIDMA.scala 175:26]
    io.mem_rd.ar.bits.burst <= dma_ip.m_axi_mm2s_arburst @[AXIDMA.scala 176:27]
    io.mem_rd.ar.bits.prot <= dma_ip.m_axi_mm2s_arprot @[AXIDMA.scala 177:26]
    io.mem_rd.ar.bits.cache <= dma_ip.m_axi_mm2s_arcache @[AXIDMA.scala 178:27]
    io.mem_rd.ar.bits.lock <= UInt<1>("h0") @[AXIDMA.scala 179:26]
    dma_ip.m_axi_mm2s_arready <= io.mem_rd.ar.ready @[AXIDMA.scala 180:32]
    dma_ip.m_axi_mm2s_rvalid <= io.mem_rd.r.valid @[AXIDMA.scala 182:31]
    dma_ip.m_axi_mm2s_rdata <= io.mem_rd.r.bits.data @[AXIDMA.scala 183:30]
    dma_ip.m_axi_mm2s_rresp <= io.mem_rd.r.bits.resp @[AXIDMA.scala 184:30]
    dma_ip.m_axi_mm2s_rlast <= io.mem_rd.r.bits.last @[AXIDMA.scala 185:30]
    io.mem_rd.r.ready <= dma_ip.m_axi_mm2s_rready @[AXIDMA.scala 186:21]
    io.stream.valid <= dma_ip.m_axis_mm2s_tvalid @[AXIDMA.scala 188:19]
    io.stream.bits.data <= dma_ip.m_axis_mm2s_tdata @[AXIDMA.scala 189:23]
    io.stream.bits.keep <= dma_ip.m_axis_mm2s_tkeep @[AXIDMA.scala 190:23]
    io.stream.bits.last <= dma_ip.m_axis_mm2s_tlast @[AXIDMA.scala 191:23]
    dma_ip.m_axis_mm2s_tready <= io.stream.ready @[AXIDMA.scala 192:32]
    io.irq <= dma_ip.mm2s_introut @[AXIDMA.scala 194:10]

