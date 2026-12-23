/*
Brute Force

class Solution {
    fun searchMatrix(matrix: Array<IntArray>, target: Int): Boolean {
        for (row in matrix)
            for (v in row)
                if (v == target) return true
        return false
    }
}
*/

/*
Better Approach

class Solution {
    fun searchMatrix(matrix: Array<IntArray>, target: Int): Boolean {
        for (row in matrix) {
            var lo = 0
            var hi = row.size - 1
            while (lo <= hi) {
                val mid = lo + (hi - lo) / 2
                if (row[mid] == target) return true
                if (row[mid] < target) lo = mid + 1 else hi = mid - 1
            }
        }
        return false
    }
}
*/

class Solution {
    fun searchMatrix(matrix: Array<IntArray>, target: Int): Boolean {
        var r = 0
        var c = matrix[0].size - 1
        while (r < matrix.size && c >= 0) {
            if (matrix[r][c] == target) return true
            if (matrix[r][c] > target) c-- else r++
        }
        return false
    }
}
