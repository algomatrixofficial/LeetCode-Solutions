/*
Brute Force

class Solution {
    func transpose(_ matrix: [[Int]]) -> [[Int]] {
        let m = matrix.count, n = matrix[0].count
        var res = [[Int]]()
        for col in 0..<n {
            var row = [Int]()
            for i in 0..<m {
                for j in 0..<n where j == col {
                    row.append(matrix[i][j])
                }
            }
            res.append(row)
        }
        return res
    }
}
*/

/*
Better Approach

class Solution {
    func transpose(_ matrix: [[Int]]) -> [[Int]] {
        let m = matrix.count, n = matrix[0].count
        return (0..<n).map { j in (0..<m).map { i in matrix[i][j] } }
    }
}
*/

class Solution {
    func transpose(_ matrix: [[Int]]) -> [[Int]] {
        let m = matrix.count, n = matrix[0].count
        var res = [[Int]](repeating: [Int](repeating: 0, count: m), count: n)
        for i in 0..<m {
            for j in 0..<n {
                res[j][i] = matrix[i][j]
            }
        }
        return res
    }
}
