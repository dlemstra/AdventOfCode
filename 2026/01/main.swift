import Foundation

func removeMaxValue(counts: inout [Int64 : Int64]) -> Int64 {
    var maxValue: Int64 = 0
    var maxKey: Int64 = 0
    for (key, value) in counts {
        if value > maxValue {
            maxValue = value
            maxKey = key
        }
    }

    counts.removeValue(forKey: maxKey)
    return maxKey
}

func removeMinValue(counts: inout [Int64 : Int64]) -> Int64 {
    var minValue: Int64 = Int64.max
    var minKey: Int64 = 0
    for (key, value) in counts {
        if value < minValue {
            minValue = value
            minKey = key
        }
    }

    counts.removeValue(forKey: minKey)
    return minKey
}

func readInput() -> [Int64] {
    do {
        return try String(contentsOfFile: "input", encoding: .utf8)
            .split(whereSeparator: \.isWhitespace)
            .map { Int64($0)! }
    } catch {
        fatalError("Failed to read input file: \(error)")
    }
}

var counts: [Int64: Int64] = [:]

var input = readInput()
for number in input {
    counts[number, default: 0] += 1
}

let max1 = removeMaxValue(counts: &counts);
let max2 = removeMaxValue(counts: &counts);
let max3 = removeMaxValue(counts: &counts);
print(max1 * max2 * max3)

let min1 = removeMinValue(counts: &counts);
let min2 = removeMinValue(counts: &counts);
let min3 = removeMinValue(counts: &counts);
print(min1 * min2 * min3)
