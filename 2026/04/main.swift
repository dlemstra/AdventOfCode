import Foundation

func readInput() -> [String] {
    do {
        return try String(contentsOfFile: "input", encoding: .utf8)
            .components(separatedBy: .newlines)
    } catch {
        fatalError("Failed to read input file: \(error)")
    }
}

struct Queue<Element> {
    private var items = [Element]()
    mutating func push(_ item: Element) {
        items.append(item)
    }
    mutating func pop() -> Element {
        return items.removeFirst()
    }
    var count: Int {
        return items.count
    }
}

extension String {
    func charAt(_ index: Int) -> String {
        return String(self[self.index(self.startIndex, offsetBy: index)])
    }
}

func isValidPattern(_ pattern: String, _ barcode: String) -> Bool {
    var patternIndex = 0
    for i in 0..<barcode.count {
        let patternChar = pattern.charAt(patternIndex % pattern.count)
        let barcodeChar = barcode.charAt(i)
        if barcodeChar != "?" && barcodeChar != patternChar {
            return false
        }

        patternIndex += 1
    }

    return true
}

func getMinimumInstructions(_ barcode: String) -> Int {
    let colors = "roygbv"
    var queue = Queue<String>()
    var barcodeChar = barcode.charAt(0)
    if barcodeChar == "?" {
        for color in colors {
            queue.push(String(color))
        }
    } else {
        queue.push(barcodeChar)
    }

    var minSize = Int.max
    while queue.count > 0 {
        let pattern = queue.pop()
        if pattern.count >= minSize {
            continue
        }

        if isValidPattern(pattern, barcode) {
            minSize = pattern.count
        } else {
            barcodeChar = barcode.charAt(pattern.count)
            if barcodeChar == "?" {
                for color in colors {
                    queue.push(pattern + String(color))
                }
            } else {
                queue.push(pattern + barcodeChar)
            }
        }
    }

    return minSize
}

let barcodes = readInput()

var total = 0
for barcode in barcodes {
    total += getMinimumInstructions(barcode)
}

print(total)
