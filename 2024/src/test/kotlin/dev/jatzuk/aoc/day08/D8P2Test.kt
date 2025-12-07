package dev.jatzuk.aoc.day08

import dev.jatzuk.aoc.util.fromResourcesReadLines
import io.kotest.core.spec.style.FunSpec
import io.kotest.matchers.shouldBe

class D8P2Test : FunSpec({

  test("example") {
    val input = "/day08/part2/input0".fromResourcesReadLines()
    val result = D8P2().solution(input)
    result.shouldBe(34)
  }

  test("solution") {
    val input = "/day08/part2/input1".fromResourcesReadLines()
    val result = D8P2().solution(input)
    result.shouldBe(1233)
  }
})
