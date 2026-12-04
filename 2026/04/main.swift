import Foundation

func readInput() -> [String] {
    do {
        return try String(contentsOfFile: "input", encoding: .utf8)
            .components(separatedBy: .newlines)
    } catch {
        fatalError("Failed to read input file: \(error)")
    }
}

func isValidPattern(_ barcode: [Character], _ length: Int) -> Bool {
    for i in 0..<barcode.count {
        let char = barcode[i]
        if char == "?" {
            continue
        }

        for j in stride(from: i + length, to: barcode.count, by: length) {
            let nextChar = barcode[j]
            if nextChar != "?" && nextChar != char {
                return false
            }
        }

        for j in stride(from: i - length, to: 0, by: -length) {
            let prevChar = barcode[j]
            if prevChar != "?" && prevChar != char {
                return false
            }
        }
    }

    return true
}

func getMinimumInstructions(_ barcode: String) -> Int {
    let characters = Array(barcode)

    for i in 1..<characters.count {
        if isValidPattern(characters, i) {
            return i
        }
    }

    return characters.count
}

let barcodes = readInput()

var total = 0
var giantBarcode = ""
for barcode in barcodes {
    total += getMinimumInstructions(barcode)
    giantBarcode += barcode
}

print(total)
print(getMinimumInstructions(giantBarcode))
