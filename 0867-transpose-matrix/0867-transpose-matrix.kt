/*
Brute Force

class Solution {
    fun transpose(matrix: Array<IntArray>): Array<IntArray> {
        val m = matrix.size
        val n = matrix[0].size
        return Array(n) { col ->
            val row = ArrayList<Int>()
            for (i in 0 until m)
                for (j in 0 until n)
                    if (j == col) row.add(matrix[i][j])
            row.toIntArray()
        }
    }
}
*/

/*
Better Approach

class Solution {
    fun transpose(matrix: Array<IntArray>): Array<IntArray> {
        val m = matrix.size
        val n = matrix[0].size
        return Array(n) { j -> IntArray(m) { i -> matrix[i][j] } }
    }
}
*/

class Solution {
    fun transpose(matrix: Array<IntArray>): Array<IntArray> {
        val m = matrix.size
        val n = matrix[0].size
        val res = Array(n) { IntArray(m) }
        for (i in 0 until m)
            for (j in 0 until n)
                res[j][i] = matrix[i][j]
        return res
    }
}
