/*
Brute Force

class Solution {
    func maximalRectangle(_ matrix: [[Character]]) -> Int {
        let m = matrix.count, n = matrix[0].count
        var best = 0
        for r1 in 0..<m { for c1 in 0..<n { for r2 in r1..<m { for c2 in c1..<n {
            var ok = true
            for r in r1...r2 { for c in c1...c2 where matrix[r][c] == "0" { ok = false } }
            if ok { best = max(best, (r2 - r1 + 1) * (c2 - c1 + 1)) }
        } } } }
        return best
    }
}
*/

/*
Better Approach

class Solution {
    func maximalRectangle(_ matrix: [[Character]]) -> Int {
        let m = matrix.count, n = matrix[0].count
        var width = [[Int]](repeating: [Int](repeating: 0, count: n), count: m)
        for r in 0..<m {
            for c in 0..<n where matrix[r][c] == "1" {
                width[r][c] = (c > 0 ? width[r][c - 1] : 0) + 1
            }
        }
        var best = 0
        for r in 0..<m {
            for c in 0..<n {
                var w = Int.max
                var k = r
                while k >= 0 && width[k][c] > 0 {
                    w = min(w, width[k][c])
                    best = max(best, w * (r - k + 1))
                    k -= 1
                }
            }
        }
        return best
    }
}
*/

class Solution {
    func maximalRectangle(_ matrix: [[Character]]) -> Int {
        let n = matrix[0].count
        var h = [Int](repeating: 0, count: n + 1)
        var best = 0
        for row in matrix {
            for c in 0..<n { h[c] = row[c] == "1" ? h[c] + 1 : 0 }
            var st = [Int]()
            for i in 0...n {
                while let t = st.last, h[t] >= h[i] {
                    st.removeLast()
                    let left = st.last ?? -1
                    best = max(best, h[t] * (i - left - 1))
                }
                st.append(i)
            }
        }
        return best
    }
}
