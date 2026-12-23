/*
Brute Force

object Solution {
    def transpose(matrix: Array[Array[Int]]): Array[Array[Int]] = {
        val m = matrix.length
        val n = matrix(0).length
        Array.tabulate(n) { col =>
            val row = scala.collection.mutable.ArrayBuffer[Int]()
            for (i <- 0 until m; j <- 0 until n if j == col) row += matrix(i)(j)
            row.toArray
        }
    }
}
*/

/*
Better Approach

object Solution {
    def transpose(matrix: Array[Array[Int]]): Array[Array[Int]] = {
        val m = matrix.length
        val n = matrix(0).length
        Array.tabulate(n, m)((j, i) => matrix(i)(j))
    }
}
*/

object Solution {
    def transpose(matrix: Array[Array[Int]]): Array[Array[Int]] = {
        val m = matrix.length
        val n = matrix(0).length
        val res = Array.ofDim[Int](n, m)
        for (i <- 0 until m; j <- 0 until n) res(j)(i) = matrix(i)(j)
        res
    }
}
