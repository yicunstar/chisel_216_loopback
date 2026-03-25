package UVL

import chisel3._
import chisel3.util._
import chisel3.stage.ChiselStage
import chisel3.experimental.{IntParam, StringParam}
import common._
import common.storage._
import common.axi._

class UVL(
           IP_INSTANCE_NAME: String = "UVLBlackBox"
         ) extends RawModule{
  val io=IO(new Bundle() {
    val UVL=Input(Bool())
    val UVL_IN=Output(Bool())
  })
  def getTCL() = {
    val s1 =
      s"\ncreate_ip -name util_vector_logic -vendor xilinx.com -library ip -version 2.0 -module_name ${IP_INSTANCE_NAME}\n"

    var s2 = s"set_property -dict [list "
    s2 += s"CONFIG.C_SIZE {1} " // 选择size为1
    s2 += s" CONFIG.C_OPERATION {not} " // 选择为取反
    s2 += s"] [get_ips ${IP_INSTANCE_NAME}]\n"

    println(s1 + s2)
  }
  getTCL();

  val ip=Module(new UVLBlackBox)
  ip.io.Op1:=io.UVL
  io.UVL_IN:= ip.io.Res
}

class UVLBlackBox extends BlackBox{
  val io=IO((new Bundle() {
    val Op1=Input(Bool())
    val Res=Output(Bool())
  }))


}