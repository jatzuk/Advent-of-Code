import Foundation

func day06Part1(input: [String]) -> Int {
  var result = 0

  let columnCount = input.first!.split(separator: " ").count
  for x in 0..<columnCount {
    var operands = [String.SubSequence]()
    for y in 0..<input.endIndex - 1 {
      let row = input[y]
      let cols = row.split(separator: " ")
      let char = cols[x]
      operands.append(char)
    }
    let row = input[input.endIndex - 1]
    let cols = row.split(separator: " ")
    let char = cols[x]

    let numbers = operands.map { Int($0)! }
    var acc = numbers.first!
    numbers.dropFirst().forEach { n in
      acc = operation(from: char.first!)(acc, n)
    }

    result += acc
  }
  return result
}

private func operation(from char: Character) -> (Int, Int) -> Int {
  return switch char {
  case "+": { (a: Int, b: Int) in a + b }
  case "-": { (a: Int, b: Int) in a - b }
  case "*": { (a: Int, b: Int) in a * b }
  default: fatalError("oopsie")
  }
}

func day06Part2(input: [String]) -> Int {
  let width = input.map(\.count).max()!

  let grid = input.map {
    Array($0.padding(toLength: width, withPad: " ", startingAt: 0))
  }
  let operators = grid.last!
  let rawNumbers = grid.dropLast()

  var result = 0
  var numbers = [Int]()

  for idx in stride(from: width - 1, through: 0, by: -1) {
    let isSeparator = grid.allSatisfy { $0[idx].isWhitespace }

    if isSeparator {
      continue
    }

    let digits = rawNumbers.compactMap { row  in
      let char = row[idx]
      return char.isNumber ? char : nil
    }

    if !digits.isEmpty {
      numbers.append(Int(String(digits))!)
    }

    let sign = operators[idx]
    if !sign.isWhitespace {
      result += processGroup(sign, numbers)
      numbers.removeAll()
    }
  }

  return result
}

private func processGroup(_ sign: Character?, _ numbers: [Int]) -> Int {
  let rest = numbers.dropFirst()
  return rest.reduce(numbers.first!, operation(from: sign!))
}
