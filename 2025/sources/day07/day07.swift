import Foundation

func day07Part1(input: [String]) -> Int {
  var grid = input.toGrid()
  var splits = 0

  for i in grid[0].indices {
    let char = grid[0][i]
    if char == "S" {
      grid[1][i] = "|"
    }
  }

  for y in 2..<grid.indices.count {
    for x in grid[y].indices {
      let char = grid[y][x]
      guard grid[y - 1][x] == "|" else {
        continue
      }

      if char == "^" {
        grid[y + 1][x - 1] = "|"
        grid[y + 1][x + 1] = "|"
        splits += 1
      } else if char == "." {
        grid[y + 1][x] = "|"
      }
    }
  }

  return splits
}

func day07Part2(input: [String]) -> Int {
  let grid = input.toGrid()
  var intGrid = grid.items.map { row in
    row.map { $0.toSafeInt() }
  }

  for i in grid[0].indices {
    let char = grid[0][i]
    if char == "S" {
      intGrid[1][i] = 1
    }
  }

  for y in 2..<grid.height - 1 {
    for x in grid[y].indices {
      let char = grid[y][x]
      let numberAbove = intGrid[y - 1][x]

      if char == "^" && numberAbove > 0 {
        let existingLeft = intGrid[y + 1][x - 1]
        let leftValue = numberAbove + existingLeft
        intGrid[y + 1][x - 1] = leftValue

        let existingRight = intGrid[y + 1][x + 1]
        let rightValue = numberAbove + existingRight
        intGrid[y + 1][x + 1] = rightValue
      } else if char == "." && numberAbove > 0 {
        intGrid[y + 1][x] += numberAbove
      }
    }
  }

  return intGrid[grid.height - 1].reduce(0) { acc, num in
    return acc + num
  }
}
