/*
Brute Force

object Solution {
    def largestRectangleArea(heights: Array[Int]): Int = {
        val n = heights.length
        var best = 0
        for (i <- 0 until n) {
            var h = Int.MaxValue
            for (j <- i until n) {
                h = math.min(h, heights(j))
                best = math.max(best, h * (j - i + 1))
            }
        }
        best
    }
}
*/

/*
Better Approach

object Solution {
    def largestRectangleArea(heights: Array[Int]): Int = {
        val n = heights.length
        val left = Array.fill(n)(-1)
        val right = Array.fill(n)(n)
        val st = scala.collection.mutable.Stack[Int]()
        for (i <- 0 until n) {
            while (st.nonEmpty && heights(st.top) >= heights(i)) st.pop()
            left(i) = if (st.isEmpty) -1 else st.top
            st.push(i)
        }
        st.clear()
        for (i <- n - 1 to 0 by -1) {
            while (st.nonEmpty && heights(st.top) >= heights(i)) st.pop()
            right(i) = if (st.isEmpty) n else st.top
            st.push(i)
        }
        (0 until n).map(i => heights(i) * (right(i) - left(i) - 1)).max
    }
}
*/

object Solution {
    def largestRectangleArea(heights: Array[Int]): Int = {
        val n = heights.length
        var best = 0
        val st = scala.collection.mutable.Stack[Int]()
        for (i <- 0 to n) {
            val cur = if (i == n) 0 else heights(i)
            while (st.nonEmpty && heights(st.top) >= cur) {
                val h = heights(st.pop())
                val left = if (st.isEmpty) -1 else st.top
                best = math.max(best, h * (i - left - 1))
            }
            st.push(i)
        }
        best
    }
}
