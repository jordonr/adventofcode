import Foundation

#if os(Linux)
    import Glibc
#endif

public class Day02: NSObject {

    let _inputPath: String
    let _inputData: [String]
    let _rainbow: [String] = ["r","o","y","g","b","v"]
    let _rainbowRoad: [String:Int] = ["r": 0,"o": 1,"y": 2,"g": 3,"b": 4,"v": 5]

    override init() {
        _inputPath = "../inputs/Day02.txt"
        // _inputPath = "../inputs/Day02-Test.txt"
        let line: String = try! String(contentsOfFile: _inputPath).trimmingCharacters(in: .newlines)
        _inputData = line.map { String($0) }

        super.init()
    }

    func partOne() {
        var total: Int = 0
        var lane: Int = 0

        for d in _inputData {
            total += getDist(lane, d)
            lane = _rainbowRoad[d]!
        }

        print("Day 02, Part 1: \(total)")
    }

    func partTwo() {
        var total: Int = 0
        var lane: Int = 0
        // var betterWay: [String:Int] = [:]
        let pathOrder: [String:Int] = ["r": 0, "v": 1, "b": 2, "g": 3, "y": 4, "o": 5]
        let betterWay: [String] = _inputData.sorted { (ls:String, rs:String) -> Bool in
            return pathOrder[ls]! < pathOrder[rs]!
        }

        for d in betterWay {
            total += getDist(lane, d)
            lane = _rainbowRoad[d]!
        }

        print("Day 02, Part 2: \(total)")
        
    }

    func getDist(_ lane: Int, _ wayPoint: String)-> Int {

        if lane < _rainbowRoad[wayPoint]! {
            return _rainbowRoad[wayPoint]! - lane 
        } else {
            return _rainbow.count - (lane - _rainbowRoad[wayPoint]!)
        }
    }
}
