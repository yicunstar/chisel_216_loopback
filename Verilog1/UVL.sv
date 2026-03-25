module UVL(
  input   io_UVL,
  output  io_UVL_IN
);
  wire  ip_Op1; // @[uvl.scala 31:16]
  wire  ip_Res; // @[uvl.scala 31:16]
  UVLBlackBox ip ( // @[uvl.scala 31:16]
    .Op1(ip_Op1),
    .Res(ip_Res)
  );
  assign io_UVL_IN = ip_Res; // @[uvl.scala 33:12]
  assign ip_Op1 = io_UVL; // @[uvl.scala 32:12]
endmodule
