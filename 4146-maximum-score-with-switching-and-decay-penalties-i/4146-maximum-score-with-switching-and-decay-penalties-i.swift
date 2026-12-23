/*
Brute Force

class Solution {
    func go(_ ev: [[Int]], _ tc: [[Int]], _ dc: [Int], _ i: Int, _ s: Int, _ run: Int) -> Int {
        if i == ev.count { return 0 }
        var best = Int.min
        for c in 0..<3 {
            let pen = c == s ? dc[c] * run : tc[s][c]
            best = max(best, ev[i][c] - pen + go(ev, tc, dc, i + 1, c, c == s ? run + 1 : 1))
        }
        return best
    }

    func maxScore(_ events: [[Int]], _ transitionCost: [[Int]], _ decay: [Int]) -> Int {
        return (0..<3).map { events[0][$0] + go(events, transitionCost, decay, 1, $0, 1) }.max()!
    }
}
*/

class Solution {
    func maxScore(_ events: [[Int]], _ transitionCost: [[Int]], _ decay: [Int]) -> Int {
        let n = events.count
        var best = [[Int]](repeating: [Int](repeating: 0, count: n + 2), count: 3)
        for s in 0..<3 { best[s][1] = events[0][s] }
        if n > 1 {
            for i in 1..<n {
                var mx = [Int](repeating: Int.min, count: 3)
                for p in 0..<3 { for k in 1...i { mx[p] = max(mx[p], best[p][k]) } }
                for s in 0..<3 {
                    for k in stride(from: i, through: 1, by: -1) { best[s][k + 1] = best[s][k] - decay[s] * k + events[i][s] }
                    var sw = Int.min
                    for p in 0..<3 where p != s { sw = max(sw, mx[p] - transitionCost[p][s]) }
                    best[s][1] = sw + events[i][s]
                }
            }
        }
        var ans = Int.min
        for s in 0..<3 { for k in 1...n { ans = max(ans, best[s][k]) } }
        return ans
    }
}
