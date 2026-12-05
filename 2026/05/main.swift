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

func pressButtons(_ buttons: [Button], maxCount: Int = Int.max) -> Int {
    var numbers: Set<Int> = [0]
    var uniqueNumbers: Set<Int> = [0]
    var count = 0

    while !numbers.isEmpty {
        if count >= maxCount {
            break
        }

        var newNumbers: Set<Int> = []
        for number in numbers {
            for button in buttons {
                let result = button.press(number: number)
                if result <= 9999 && uniqueNumbers.insert(result).inserted {
                    newNumbers.insert(result)
                }
            }
        }

        numbers = newNumbers
        count += 1
    }

    return uniqueNumbers.reduce(0, +)
}

let input = readInput()
let buttons = createButtons(input)

print(pressButtons(buttons, maxCount: 3))
print(pressButtons(buttons))
