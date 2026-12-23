/*
Brute Force

class Solution {
    func searchMatrix(_ matrix: [[Int]], _ target: Int) -> Bool {
        for row in matrix {
            for v in row where v == target {
                return true
            }
        }
        return false
    }
}
*/

/*
Better Approach

class Solution {
    func searchMatrix(_ matrix: [[Int]], _ target: Int) -> Bool {
        for row in matrix {
            var lo = 0, hi = row.count - 1
            while lo <= hi {
                let mid = lo + (hi - lo) / 2
                if row[mid] == target { return true }
                if row[mid] < target { lo = mid + 1 } else { hi = mid - 1 }
            }
        }
        return false
    }
}
*/

class Solution {
    func searchMatrix(_ matrix: [[Int]], _ target: Int) -> Bool {
        var r = 0, c = matrix[0].count - 1
        while r < matrix.count && c >= 0 {
            if matrix[r][c] == target { return true }
            if matrix[r][c] > target { c -= 1 } else { r += 1 }
        }
        return false
    }
}
