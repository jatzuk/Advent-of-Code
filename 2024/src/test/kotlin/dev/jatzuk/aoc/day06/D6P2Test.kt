package dev.jatzuk.aoc.day06

import dev.jatzuk.aoc.util.fromResourcesReadLines
import io.kotest.core.spec.style.FunSpec
import io.kotest.matchers.shouldBe

class D6P2Test : FunSpec({

  test("example") {
    val input = "/day06/part2/input0".fromResourcesReadLines()
    val result = D6P2().solution(input)
    result.shouldBe(6)
  }

  test("solution") {
    val input = "/day06/part2/input1".fromResourcesReadLines()
    val result = D6P2().solution(input)
    result.shouldBe(1503)
  }
})
