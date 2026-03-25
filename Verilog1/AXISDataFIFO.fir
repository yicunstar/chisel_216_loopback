circuit AXISDataFIFO :
  extmodule axis_data_fifo_0 :
    input s_axis_aclk : Clock
    input s_axis_aresetn : UInt<1>
    input s_axis_tvalid : UInt<1>
    output s_axis_tready : UInt<1>
    input s_axis_tdata : UInt<128>
    input s_axis_tkeep : UInt<16>
    input s_axis_tlast : UInt<1>
    input m_axis_aclk : Clock
    output m_axis_tvalid : UInt<1>
    input m_axis_tready : UInt<1>
    output m_axis_tdata : UInt<128>
    output m_axis_tkeep : UInt<16>
    output m_axis_tlast : UInt<1>
    defname = axis_data_fifo_0

  module AXISDataFIFO :
    input clock : Clock
    input reset : UInt<1>
    output io : { flip s_aclk : Clock, flip m_aclk : Clock, flip resetn : UInt<1>, flip s_axis : { flip ready : UInt<1>, valid : UInt<1>, bits : { tdata : UInt<128>, tkeep : UInt<16>, tlast : UInt<1>}}, m_axis : { flip ready : UInt<1>, valid : UInt<1>, bits : { tdata : UInt<128>, tkeep : UInt<16>, tlast : UInt<1>}}}

    inst fifo_ip of axis_data_fifo_0 @[AXIStreamFIFO.scala 79:23]
    fifo_ip.m_axis_tlast is invalid
    fifo_ip.m_axis_tkeep is invalid
    fifo_ip.m_axis_tdata is invalid
    fifo_ip.m_axis_tready is invalid
    fifo_ip.m_axis_tvalid is invalid
    fifo_ip.m_axis_aclk is invalid
    fifo_ip.s_axis_tlast is invalid
    fifo_ip.s_axis_tkeep is invalid
    fifo_ip.s_axis_tdata is invalid
    fifo_ip.s_axis_tready is invalid
    fifo_ip.s_axis_tvalid is invalid
    fifo_ip.s_axis_aresetn is invalid
    fifo_ip.s_axis_aclk is invalid
    fifo_ip.s_axis_aclk <= io.s_aclk @[AXIStreamFIFO.scala 81:26]
    fifo_ip.s_axis_aresetn <= io.resetn @[AXIStreamFIFO.scala 82:29]
    fifo_ip.m_axis_aclk <= io.m_aclk @[AXIStreamFIFO.scala 85:28]
    fifo_ip.s_axis_tvalid <= io.s_axis.valid @[AXIStreamFIFO.scala 90:28]
    fifo_ip.s_axis_tdata <= io.s_axis.bits.tdata @[AXIStreamFIFO.scala 91:27]
    fifo_ip.s_axis_tkeep <= io.s_axis.bits.tkeep @[AXIStreamFIFO.scala 92:27]
    fifo_ip.s_axis_tlast <= io.s_axis.bits.tlast @[AXIStreamFIFO.scala 93:27]
    io.s_axis.ready <= fifo_ip.s_axis_tready @[AXIStreamFIFO.scala 94:19]
    io.m_axis.valid <= fifo_ip.m_axis_tvalid @[AXIStreamFIFO.scala 96:19]
    io.m_axis.bits.tdata <= fifo_ip.m_axis_tdata @[AXIStreamFIFO.scala 97:24]
    io.m_axis.bits.tkeep <= fifo_ip.m_axis_tkeep @[AXIStreamFIFO.scala 98:24]
    io.m_axis.bits.tlast <= fifo_ip.m_axis_tlast @[AXIStreamFIFO.scala 99:24]
    fifo_ip.m_axis_tready <= io.m_axis.ready @[AXIStreamFIFO.scala 100:28]

