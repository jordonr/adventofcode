import Foundation

#if os(Linux)
    import Glibc
#endif

public class Day01: NSObject {

    let _inputPath: String
    let _inputData: [String]
    var _counter: [String:Int]

    override init() {
        _inputPath = "../inputs/Day01.txt"
        _inputData = try! String(contentsOfFile: _inputPath).trimmingCharacters(in: .newlines)
            .components(separatedBy: .newlines)
        _counter = [:]

        for line: String in _inputData {
            if _counter.keys.contains(line) {
                _counter[line]! += 1
            } else {
                _counter[line] = 1
            }
        }

        super.init()
    }

    func partOne() {
        var total: Int = 1
        let sortedCounter = _counter.sorted { $0.value > $1.value }.prefix(3)

        for element in sortedCounter {
            total = total * Int(element.key)!
        }

        print("Day 01, Part 1: \(total)")
    }

    func partTwo() {
        var total: Int = 1
        let sortedCounter = _counter.sorted { $0.value < $1.value }.prefix(3)

        for element in sortedCounter {
            total = total * Int(element.key)!
        }

        print("Day 01, Part 2: \(total)")
        
    }
}
