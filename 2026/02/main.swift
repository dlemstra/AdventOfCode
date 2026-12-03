import Foundation

func readInput() -> [Character] {
    do {
        return try Array(String(contentsOfFile: "input", encoding: .utf8))
    } catch {
        fatalError("Failed to read input file: \(error)")
    }
}

func countSteps(_ program: [Character]) -> Int {
    let pattern = Array("roygbv")
    var pos = 0
    var steps = 0
    for code in program {
        let index = pattern.firstIndex(of: code)!
        if (index == pos) {
            steps += pattern.count
        } else if index < pos {
            steps += pattern.count - (pos - index)
        } else {
            steps += index - pos
        }

        pos = index
    }

    return steps
}

func countCode(_ program: [Character], _ pattern: Character) -> Int {
    var count = 0
    for code in program {
        if code == pattern {
            count += 1
        }
    }

    return count
}

func countMax(_ program: [Character]) -> Int {
    let bestOrder = Array("rvbgyo")

    var maxCount = bestOrder.count
    var previous = Character(" ")
    for code in bestOrder {
        let count = countCode(program, code)

        if count > 0 {
            if previous != " " {
                let currentIndex = bestOrder.firstIndex(of: code)!
                let previousIndex = bestOrder.firstIndex(of: previous)!
                let steps = currentIndex - previousIndex
                maxCount += bestOrder.count - steps
            }

            maxCount += bestOrder.count * (count - 1)
            previous = code
        }
    }

    return maxCount
}

let program = readInput()

print(countSteps(program))
print(countMax(program))
