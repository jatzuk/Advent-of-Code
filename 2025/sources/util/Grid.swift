struct Grid: Hashable {
  var items: [[Character]]

  var indices: Range<Int> {
    return items.indices
  }

  var height: Int {
    return items.count
  }

  var isSymmetricFast: Bool { 
    return height == items[0].count
  }

  var isSymmetric: Bool { 
    return items.allSatisfy { $0.count == height }
  }

  subscript(y: Int) -> [Character] {
    get {
      items[y]
    }
    set {
      items[y] = newValue
    }
  }

  subscript(y: Int, x: Int) -> Character {
    get {
      return items[y][x]
    }
    set {
      items[y][x] = newValue
    }
  }

  func directions() -> [(Int, Int)] {
    return [
      (-1, -1), (-1, 0), (-1, 1),
      (0, -1), (0, 1),
      (1, -1), (1, 0), (1, 1),
    ]
  }

  func prettyPrint() {
    for row in items {
      for char in row {
        print(char, terminator: " ")
      }
      print()
    }
  }

  func printRow(_ y: Int) { 
    for char in items[y] {
      print(char, terminator: " ")
    }
    print()
  }
}

extension [String] {

  func toGrid() -> Grid {
    let elements = self.map { row in
      row.map { $0 }
    }
    return Grid(items: elements)
  }
}
