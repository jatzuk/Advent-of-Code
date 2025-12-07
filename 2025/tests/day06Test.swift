import Testing

@testable import aoc2025_swift

@Test func day06Part1ExampleTest() async throws {
  let input = [
    "123 328  51 64",
    " 45 64  387 23 ",
    "  6 98  215 314",
    "*   +   *   + ",
  ]
  let result = day06Part1(input: input)
  #expect(result == 4277556)
}

@Test func day06Part1Test() async throws {
  let input = readInputAsLines(path: "sources/day06/input", trimLines: false)
  let result = day06Part1(input: input)
  #expect(result == 4771265398012)
}

@Test func day06Part2ExampleTest() async throws {
  let input = [
    "123 328  51 64 ",
    " 45 64  387 23 ",
    "  6 98  215 314",
    "*   +   *   + ",
  ]
  let result = day06Part2(input: input)
  #expect(result == 3263827)
}

@Test func day06Part2Test() async throws {
  let input = readInputAsLines(path: "sources/day06/input", trimLines: false)
  let result = day06Part2(input: input)
  #expect(result == 10695785245101)
}
