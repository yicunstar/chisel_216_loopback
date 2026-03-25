// ManualBatchGenerator.scala
import chisel3._
import chisel3.stage.ChiselStage
import java.nio.file.{Files, Paths}
import scala.io.Source

object ManualBatchGenerator extends App {
  
  // 定义要生成的模块
  // 格式: (模块名称, 文件路径, 包名, 对象名, 输出文件名, 参数列表)
  val modules = Seq(
    // 格式: (输出子目录, 对象名, 文件路径)
    ("dma", "AXIDMA_Verilog", "/home/ylduan/FPGA_Program/my_program/zcu216_chisel/axidma/src/AXIDMA.scala"),
    ("axi", "AXIStreamFIFO", "/home/ylduan/FPGA_Program/my_program/zcu216_chisel/common/axi/AXIStreamFIFO.scala"),
    ("led", "LED_Verilog", "/home/ylduan/FPGA_Program/my_program/zcu216_chisel/led/src/led.scala"),
    // 可以继续添加更多
  )
  
  val outputRoot = "/home/ylduan/FPGA_Program/my_program/zcu216_chisel/generated"
  
  println(s"📋 计划生成 ${modules.length} 个模块")
  
  modules.foreach { case (subDir, objName, filePath) =>
    println(s"\n⚙️ 处理: $objName")
    
    // 创建输出目录
    val targetDir = Paths.get(outputRoot, subDir).toString
    Files.createDirectories(Paths.get(targetDir))
    
    // 切换到文件所在目录并运行mill
    val file = new java.io.File(filePath)
    val fileDir = file.getParentFile.getAbsolutePath
    
    // 这里假设每个模块都有自己的runMain对象
    val cmd = s"cd $fileDir && mill _.runMain $objName"
    println(s"运行: $cmd")
    
    import scala.sys.process._
    val exitCode = cmd.!
    if (exitCode == 0) {
      println(s"✅ $objName 生成成功 -> $targetDir/")
    } else {
      println(s"❌ $objName 生成失败")
    }
  }
}
