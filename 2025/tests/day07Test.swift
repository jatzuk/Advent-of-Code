import Testing

@testable import aoc2025_swift

@Test func day07Part1ExampleTest() async throws {
  let input = [
    ".......S.......",
    "...............",
    ".......^.......",
    "...............",
    "......^.^......",
    "...............",
    ".....^.^.^.....",
    "...............",
    "....^.^...^....",
    "...............",
    "...^.^...^.^...",
    "...............",
    "..^...^.....^..",
    "...............",
    ".^.^.^.^.^...^.",
    "...............",
  ]
  let result = day07Part1(input: input)
  #expect(result == 21)
}

@Test func day07Part1Test() async throws {
  let input = readInputAsLines(path: "sources/day07/input")
  let result = day07Part1(input: input)
  #expect(result == 1660)
}

@Test func day07Part2ExampleTest() async throws {
  let input = [
    ".......S.......",
    "...............",
    ".......^.......",
    "...............",
    "......^.^......",
    "...............",
    ".....^.^.^.....",
    "...............",
    "....^.^...^....",
    "...............",
    "...^.^...^.^...",
    "...............",
    "..^...^.....^..",
    "...............",
    ".^.^.^.^.^...^.",
    "...............",
  ]
  let result = day07Part2(input: input)
  #expect(result == 40)
}

@Test func day07Part2Test() async throws {
  let input = readInputAsLines(path: "sources/day07/input")
  let result = day07Part2(input: input)
  #expect(result == 305999729392659)
}
