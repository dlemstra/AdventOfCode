import Foundation

func readInput() -> [[Character]] {
    do {
        return try String(contentsOfFile: "input", encoding: .utf8)
            .components(separatedBy: .newlines)
            .map { Array($0) }
    } catch {
        fatalError("Failed to read input file: \(error)")
    }
}

func countSquares(_ maze: [[Character]]) -> Int {
    var count = 0
    for y in 0..<maze.count - 1 {
        for x in 0..<maze[y].count - 1 {
            if maze[y][x] == "#" {
                for xx in x+1..<maze[y].count {
                    if maze[y][xx] == "#" {
                        let distance = xx - x
                        if (y + distance < maze.count && maze[y + distance][x] == "#" && maze[y + distance][xx] == "#") {
                            count += 1
                        }
                    }
                }
            }
        }
    }
    return count
}

let maze = readInput()

print(countSquares(maze))

