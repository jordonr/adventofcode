import Foundation

#if os(Linux)
    import Glibc
#endif

public class Day03: NSObject {

    let _inputPath: String
    let _inputData: [String]
    var _grid: [[Substring]]

    override init() {
        _inputPath = "../inputs/Day03.txt"
        // _inputPath = "../inputs/Day03-Test.txt"
        _inputData = try! String(contentsOfFile: _inputPath).trimmingCharacters(in: .newlines)
            .components(separatedBy: .newlines)
        _grid = []

        super.init()
    }

    func partOne() {
        var total: Int = 0
        
        _grid = makeGrid()
        let rBound: Int = _grid.count - 1
        let cBound: Int = _grid[0].count - 1

        for r in 0...rBound {
            for c in 0...cBound {
                // Find First
                if _grid[r][c] == "#" {
                    var tracker: String = ""
                    for i in 1...rBound {
                        
                        if(r+i <= rBound && c+i <= cBound) {
                            tracker.append(String(_grid[r][c+i]))
                            tracker.append(String(_grid[r+i][c]))
                            tracker.append(String(_grid[r+i][c+i]))

                            if tracker == "###" {
                                total += 1
                            }

                            tracker = ""
                        }
                    }
                }
            }
        }

        print("Day 03, Part 1: \(total)")
    }

    func partTwo() {
        let total: Int = 0


        print("Day 03, Part 2: \(total)")
        
    }

    func makeGrid() -> [[Substring]] {
        var grid: [[Substring]] = [[Substring]]()

        for line in _inputData {
            let parts = line.split(separator: "")
            grid.append(parts)
        }

        return grid
    }
}
