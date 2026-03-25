package led

import chisel3._
import chiseltest._
import org.scalatest.flatspec.AnyFlatSpec

class SimpleTest extends AnyFlatSpec with ChiselScalatestTester {
  "LED" should "work" in {
    test(new LED) { dut =>
      println("Testing LED...")

      // 运行一些周期
      for (_ <- 0 until 100) {
        dut.clock.step(1)
      }

      println("Done")
    }
  }
}

object RunSimpleTest extends App {
  (new SimpleTest).execute()
}