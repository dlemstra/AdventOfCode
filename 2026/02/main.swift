import Foundation

func readInput() -> [Character] {
    do {
        return try Array(String(contentsOfFile: "input", encoding: .utf8))
    } catch {
        fatalError("Failed to read input file: \(error)")
    }
}

let program = readInput()
let pattern = Array("roygbv")

var pos = 0
var part1 = 0
for code in program {
    let index = pattern.firstIndex(of: code)!
    if (index == pos) {
        part1 += pattern.count
    } else if index < pos {
        part1 += pattern.count - (pos - index)
    } else {
        part1 += index - pos
    }

    pos = index
}

print(part1)
