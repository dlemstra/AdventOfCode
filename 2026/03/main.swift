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

struct Point {
    let x: Int
    let y: Int
}

extension Point: Comparable, CustomStringConvertible {
    static func < (lhs: Point, rhs: Point) -> Bool {
        lhs.x == rhs.x ? lhs.y < rhs.y : lhs.x < rhs.x
    }

    public var description: String { return "(\(x), \(y))" }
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

func isTree(_ maze: [[Character]], _ point: Point) -> Bool {
    return point.y >= 0 && point.x >= 0 && point.y < maze.count && point.x < maze[0].count && maze[point.y][point.x] == "#"
}

func isValidGrid(_ maze: [[Character]], _ p0: Point, _ p1: Point, _ p2: Point, _ p3: Point) -> Bool {
    return isTree(maze, p0) && isTree(maze, p1) && isTree(maze, p2) && isTree(maze, p3)
}

func squareIdentifier(_ p0: Point, _ p1: Point, _ p2: Point, _ p3: Point) -> String {
    let points = [p0, p1, p2, p3].sorted()
    return points.map { $0.description }.joined(separator: "-")
}

func countSquaresIncludingRotated(_ maze: [[Character]]) -> Int {
    var foundSquares: Set<String> = []
    for y in 0..<maze.count - 1 {
        for x in 0..<maze[y].count - 1 {
            if maze[y][x] == "#" {
                for yy in y..<maze.count {
                    for xx in x+1..<maze[y].count {
                        if maze[yy][xx] == "#" {
                            let yDistance = yy - y
                            let xDistance = xx - x

                            let p0 = Point(x: x, y: y)
                            let p1 = Point(x: xx, y: yy)
                            let p2 = Point(x: x - yDistance, y: y + xDistance)
                            let p3 = Point(x: xx - yDistance, y: yy + xDistance)

                            if isValidGrid(maze, p0, p1, p2, p3) {
                                foundSquares.insert(squareIdentifier(p0, p1, p2, p3))
                            }
                        }
                    }
                }
            }
        }
    }

    return foundSquares.count
}

let maze = readInput()

print(countSquares(maze))
print(countSquaresIncludingRotated(maze))

