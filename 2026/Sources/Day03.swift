import Foundation

#if os(Linux)
    import Glibc
#endif

public class Day03: NSObject {

    let _inputPath: String
    let _inputData: [String]
    var _grid: [[Substring]]
    var _coords: [[Int]]

    override init() {
        _inputPath = "../inputs/Day03.txt"
        // _inputPath = "../inputs/Day03-Test.txt"
        _inputData = try! String(contentsOfFile: _inputPath).trimmingCharacters(in: .newlines)
            .components(separatedBy: .newlines)
        _grid = []
        _coords = []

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
                    _coords.append([r, c])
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
        var total: Int = 0

        let limit = _coords.count-1
        for i in 0...limit {
            let pointA = _coords[i]
            for j in i...limit {
                let pointB = _coords[j]
                let ab = getDist(pointA, pointB)

                for y in j...limit {
                    let pointC = _coords[y]
                    let ac = getDist(pointA, pointC)
                    let bc = getDist(pointB, pointC)

                    if(ab != ac && ab != bc && ac != bc) {
                        continue
                    }

                    for z in y...limit {
                        let pointD = _coords[z]
                        let ad = getDist(pointA, pointD)
                        let bd = getDist(pointB, pointD)
                        let cd = getDist(pointC, pointD)
                        let minDist = min(ab, ac, ad, bc, bd, cd)

                        var tracker: [Float:Int] = [:]
                        for d in [ab, ac, ad, bc, bd, cd] {
                            if tracker.keys.contains(d) {
                                tracker[d]! += 1
                            } else {
                                tracker[d] = 1
                            }
                        }

                        let maxTracker = tracker.max { $0.value < $1.value }

                        if minDist > 0 && tracker.count == 2 && maxTracker!.value == 4 {
                            // print("Square:", pointA,pointB,pointC,pointD)
                            total += 1
                        }
                    }
                }
            }
        }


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

    func getDist(_ a: [Int], _ p: [Int]) -> Float {
        // Check if this is right
        let dist:Float = Float((p[0] - a[0]) * (p[0] - a[0]) + (p[1] - a[1]) * (p[1] - a[1]))
        return dist.squareRoot()
    }
}
