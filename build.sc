import mill._, scalalib._, publish._
import mill.scalalib._
import mill.scalalib.scalafmt.ScalafmtModule
import scala.util._
import mill.bsp._

object Setting {
  val chiselVersion = "3.4.4"
  val chiseltestVersion = "0.3.3"
  val scalatestVersion = "3.2.9"

  def scalacOptions = Seq(
    "-Xsource:2.11",
    "-language:reflectiveCalls",
    "-deprecation",
    "-feature",
    "-Xcheckinit",
    "-P:chiselplugin:useBundlePlugin"
  )
  def scalacPluginIvyDeps = Agg(
    ivy"edu.berkeley.cs:::chisel3-plugin:3.4.4",
    ivy"org.scalamacros:::paradise:2.1.1"
  )
}

// ⭐ 1. 先定义 BaseChiselModule
trait BaseChiselModule extends ScalaModule {
  override def scalaVersion = "2.12.13"
  override def scalacOptions = Setting.scalacOptions
  override def scalacPluginIvyDeps = Setting.scalacPluginIvyDeps
  override def ivyDeps = Agg(
    ivy"edu.berkeley.cs::chisel3:3.4.4"
  )
}
// ⭐ 2. 再定义 ChiselTestModule（依赖 BaseChiselModule）
trait ChiselTestModule extends BaseChiselModule {
  override def ivyDeps = super.ivyDeps() ++ Agg(
    ivy"edu.berkeley.cs::chiseltest:0.3.3",    // 注意：3.4.4 用 0.3.3
    ivy"org.scalatest::scalatest:3.2.9"
  )


}

object common extends ScalaModule {
  override def scalaVersion = "2.12.13"
  override def scalacOptions = Setting.scalacOptions
  override def scalacPluginIvyDeps = Setting.scalacPluginIvyDeps
  override def ivyDeps = Agg(
    ivy"edu.berkeley.cs::chisel3:3.4.4"
  )

  override def mainClass = Some("common.elaborate")
}

object qdma extends ScalaModule {
  override def scalaVersion = "2.12.13"
  override def scalacOptions = Setting.scalacOptions
  override def scalacPluginIvyDeps = Setting.scalacPluginIvyDeps
  override def ivyDeps = Agg(
    ivy"edu.berkeley.cs::chisel3:3.4.4"
  )
  override def moduleDeps = Seq(common)
  override def mainClass = Some("qdma.elaborate")
}

object gpio extends ScalaModule {
  override def scalaVersion = "2.12.13"
  override def scalacOptions = Setting.scalacOptions
  override def scalacPluginIvyDeps = Setting.scalacPluginIvyDeps
  override def ivyDeps = Agg(
    ivy"edu.berkeley.cs::chisel3:3.4.4"
  )
  def moduleDeps = Seq(common)
  def mainClass = Some("gpio.elaborate")
}

object led extends ScalaModule {
  override def scalaVersion = "2.12.13"
  override def scalacOptions = Setting.scalacOptions
  override def scalacPluginIvyDeps = Setting.scalacPluginIvyDeps

  // ⭐ 修改这里：添加测试依赖
  override def ivyDeps = super.ivyDeps() ++ Agg(
    ivy"edu.berkeley.cs::chisel3:3.4.4",
    ivy"edu.berkeley.cs::chiseltest:0.3.3",
    ivy"org.scalatest::scalatest:3.2.9"
  )

  def mainClass = Some("led.elaborate")
}
object memory extends ScalaModule {
  override def scalaVersion = "2.12.13"
  override def scalacOptions = Setting.scalacOptions
  override def scalacPluginIvyDeps = Setting.scalacPluginIvyDeps
  override def ivyDeps = Agg(
    ivy"edu.berkeley.cs::chisel3:3.4.4"
  )
  def moduleDeps = Seq(common)
  def mainClass = Some("memory.elaborate")
}

object axidma extends ScalaModule {
  override def scalaVersion = "2.12.13"
  override def scalacOptions = Setting.scalacOptions
  override def scalacPluginIvyDeps = Setting.scalacPluginIvyDeps
  override def ivyDeps = Agg(
    ivy"edu.berkeley.cs::chisel3:3.4.4"
  )
  def moduleDeps = Seq(common)
  def mainClass = Some("axi_dma.elaborate")
}

object project_foo extends ScalaModule {
  override def scalaVersion = "2.12.13"
  override def scalacOptions = Setting.scalacOptions
  override def scalacPluginIvyDeps = Setting.scalacPluginIvyDeps
  override def ivyDeps = Agg(
    ivy"edu.berkeley.cs::chisel3:3.4.4"
  )
  def moduleDeps = Seq(common, qdma, gpio, led, memory, axidma,GPIO1)
  def mainClass = Some("project_foo.elaborate")
}

object GPIO1 extends ScalaModule {
  override def scalaVersion = "2.12.13"
  override def scalacOptions = Setting.scalacOptions
  override def scalacPluginIvyDeps = Setting.scalacPluginIvyDeps
  override def ivyDeps = Agg(
    ivy"edu.berkeley.cs::chisel3:3.4.4"
  )
  override def moduleDeps = Seq(common)

}

object UVL extends ScalaModule {
  override def scalaVersion = "2.12.13"
  override def scalacOptions = Setting.scalacOptions
  override def scalacPluginIvyDeps = Setting.scalacPluginIvyDeps
  override def ivyDeps = Agg(
    ivy"edu.berkeley.cs::chisel3:3.4.4"
  )
  override def moduleDeps = Seq(common)

}
