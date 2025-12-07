extension Character { 

  func toSafeInt() -> Int { 
    return Int(String(self)) ?? 0
  }
}