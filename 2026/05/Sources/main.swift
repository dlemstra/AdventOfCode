import Algorithms
import Foundation

func readInput() -> [String] {
    do {
        return try String(contentsOfFile: "input", encoding: .utf8)
            .split(whereSeparator: \.isWhitespace)
            .map(String.init)
    } catch {
        fatalError("Failed to read input file: \(error)")
    }
}

protocol Button {
    func press(number: Int) -> Int
}

struct Append : Button {
    let number: Int

    func press(number: Int) -> Int {
        return number * 10 + self.number
    }
}

struct Multiply : Button {
    let number: Int

    func press(number: Int) -> Int {
        return number * self.number
    }
}

struct Divide : Button {
    let number: Int

    func press(number: Int) -> Int {
        return number / self.number
    }
}

struct Octal: Button {
    func press(number: Int) -> Int {
        return Int(String(number, radix: 8))!
    }
}

struct Change: Button {
    let from: Int
    let to: Int

    func press(number: Int) -> Int {
        let value = String(number).replacingOccurrences(of: String(from), with: String(to))
        return Int(value)!
    }
}

struct Backspace: Button {
    func press(number: Int) -> Int {
        return number / 10
    }
}

func createButtons(_ input: [String]) -> [Button] {
    var buttons: [Button] = []
    for line in input {
        let characters = Array(line)
        switch characters.count {
            case 3:
                if let number = Int(String(characters[1])) {
                    buttons.append(Append(number: number))
                }
            case 4:
                if let number = Int(String(characters[2])) {
                    if (characters[1] == "*") {
                        buttons.append(Multiply(number: number))
                    } else if (characters[1] == "/") {
                        buttons.append(Divide(number: number))
                    }
                }
            case 5:
                buttons.append(Octal())
            case 6:
                if (characters[1] == "b") {
                    buttons.append(Backspace())
                } else {
                    if let from = Int(String(characters[1])) {
                        if let to = Int(String(characters[4])) {
                            buttons.append(Change(from: from, to: to))
                        }
                    }
                }
            default:
                break
        }
    }

    return buttons
}

func pressButtons(_ buttons: [Button], _ values: [Int]) -> Int {
    var result = 0
    for index in values {
        result = buttons[index].press(number: result)
    }

    return result
}

func permutations(_ size: Int,maxCount: Int) -> AnySequence<[Int]> {
    precondition(maxCount >= 0)

    let values = Array(0..<size)
    return AnySequence {
        var indices = [0]
        var finished = values.isEmpty || maxCount == 0

        return AnyIterator<[Int]> {
            guard !finished else { return nil }

            let result = indices.map { values[$0] }

            var position = indices.count - 1
            while position >= 0 && indices[position] == values.count - 1 {
                indices[position] = 0
                position -= 1
            }

            if position >= 0 {
                indices[position] += 1
            } else if indices.count < maxCount {
                indices.append(0)
            } else {
                finished = true
            }

            return result
        }
    }
}

let input = readInput()
let buttons = createButtons(input)

var uniqueNumbers: Set<Int> = []
for permutation in permutations(buttons.count, maxCount: 3) {
    let result = pressButtons(buttons, permutation)
    uniqueNumbers.insert(result)
}

var total = 0
for number in uniqueNumbers {
    total += number
}
print(total)

// print(result.count) // 120
