circuit UVL :
  extmodule UVLBlackBox :
    input Op1 : UInt<1>
    output Res : UInt<1>
    defname = UVLBlackBox

  module UVL :
    output io : { flip UVL : UInt<1>, UVL_IN : UInt<1>}

    inst ip of UVLBlackBox @[uvl.scala 31:16]
    ip.Res is invalid
    ip.Op1 is invalid
    ip.Op1 <= io.UVL @[uvl.scala 32:12]
    io.UVL_IN <= ip.Res @[uvl.scala 33:12]

