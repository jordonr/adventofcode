import Foundation

#if os(Linux)
    import Glibc
#endif

public class Day08: NSObject {

    let _inputPath: String
    let _inputData: [String]
    var _junctionDistance: [String:Double]
    var _junctionDistanceSorted: [String:Double]

    override init() {
        // _inputPath = "../inputs/Day08.txt"
        _inputPath = "../inputs/Day08-Test.txt"
        _inputData = try! String(contentsOfFile: _inputPath, encoding: .ascii ).trimmingCharacters(in: .newlines)
            .components(separatedBy: .newlines)
        _junctionDistance = [:]
        _junctionDistanceSorted = [:]

        super.init()
    }

    func Part1() {
        var tally: Int = 0

        for p in _inputData {
            let p_point = Point3D(p.split(separator: ",").map({Double($0)!}))
            
            for j in _inputData {
                let key1 = String(format: "%@|%@", p, j)
                let key2 = String(format: "%@|%@", j, p)
                
                if _junctionDistance[key1] != nil {
                    continue 
                }

                let j_point = Point3D(j.split(separator: ",").map({Double($0)!}))

                let dist = p_point.calcDistance(j_point)

                if dist != 0 {
                    _junctionDistance[key1] = dist 
                    // _junctionDistance[key2] = dist 
                }
            }
        }

        let _junctionDistanceSorted = _junctionDistance.sorted(by: { $0.value < $1.value })
        var junctionTracker: [Set<String>] = []
        let seed:[String] = String(_junctionDistanceSorted.first!.key).split(separator: "|").map({String($0)})
        junctionTracker = [Set(seed)] // Seed values
        var cache: Set<String> = Set<String>()

        for i in 0...10 {
            print(i)
            let jds = _junctionDistanceSorted[i]
            print(jds)
            var points = String(jds.key).split(separator: "|").map({String($0)})

            if cache.contains(points[0]) {
                continue
            }

            cache.insert(points[0])

            for i in 0...junctionTracker.count - 1 {
                if(junctionTracker[i].contains(points[0]) || junctionTracker[i].contains(points[1])) {
                    junctionTracker[i].insert(points[0])
                    junctionTracker[i].insert(points[1])
                } else {
                    junctionTracker.append(Set(points))
                }
            }
        }

        for jt in junctionTracker {
            print(jt)
            print(jt.count)
        }

        // print(_junctionDistance)
        // 


        print("Day 08, Part 1: \(tally)")
    }

    func Part2() {
        var tally: Int = 0


        print("Day 08, Part 2: \(tally)")
    }
}

// (key: "941,993,340|739,650,466", value: 417.52724462003675)

public class Point3D: NSObject {

    var x:Double
    var y:Double 
    var z:Double

    init(_ point_data:Array<Double>) {
         
        self.x = point_data[0]
        self.y = point_data[1]
        self.z = point_data[2]

    }

    func calcDistance(_ spot:Point3D) -> Double {

        let tmp:Double = sqrt(pow((self.x - spot.x), 2) + pow((self.y - spot.y), 2) + pow((self.z - spot.z), 2))

        return tmp 

    }
}