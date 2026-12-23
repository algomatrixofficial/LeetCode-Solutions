/*
Brute Force

object Solution {
    def searchMatrix(matrix: Array[Array[Int]], target: Int): Boolean = {
        matrix.exists(_.contains(target))
    }
}
*/

/*
Better Approach

object Solution {
    def searchMatrix(matrix: Array[Array[Int]], target: Int): Boolean = {
        matrix.exists { row =>
            var lo = 0
            var hi = row.length - 1
            var found = false
            while (lo <= hi && !found) {
                val mid = lo + (hi - lo) / 2
                if (row(mid) == target) found = true
                else if (row(mid) < target) lo = mid + 1
                else hi = mid - 1
            }
            found
        }
    }
}
*/

object Solution {
    def searchMatrix(matrix: Array[Array[Int]], target: Int): Boolean = {
        var r = 0
        var c = matrix(0).length - 1
        while (r < matrix.length && c >= 0) {
            if (matrix(r)(c) == target) return true
            if (matrix(r)(c) > target) c -= 1 else r += 1
        }
        false
    }
}
