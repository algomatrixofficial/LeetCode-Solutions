/*
Brute Force

class Solution {
    fun largestRectangleArea(heights: IntArray): Int {
        val n = heights.size
        var best = 0
        for (i in 0 until n) {
            var h = Int.MAX_VALUE
            for (j in i until n) {
                h = minOf(h, heights[j])
                best = maxOf(best, h * (j - i + 1))
            }
        }
        return best
    }
}
*/

/*
Better Approach

class Solution {
    fun largestRectangleArea(heights: IntArray): Int {
        val n = heights.size
        val left = IntArray(n)
        val right = IntArray(n)
        val st = java.util.ArrayDeque<Int>()
        for (i in 0 until n) {
            while (st.isNotEmpty() && heights[st.peek()] >= heights[i]) st.pop()
            left[i] = if (st.isEmpty()) -1 else st.peek()
            st.push(i)
        }
        st.clear()
        for (i in n - 1 downTo 0) {
            while (st.isNotEmpty() && heights[st.peek()] >= heights[i]) st.pop()
            right[i] = if (st.isEmpty()) n else st.peek()
            st.push(i)
        }
        var best = 0
        for (i in 0 until n) best = maxOf(best, heights[i] * (right[i] - left[i] - 1))
        return best
    }
}
*/

class Solution {
    fun largestRectangleArea(heights: IntArray): Int {
        val n = heights.size
        var best = 0
        val st = java.util.ArrayDeque<Int>()
        for (i in 0..n) {
            val cur = if (i == n) 0 else heights[i]
            while (st.isNotEmpty() && heights[st.peek()] >= cur) {
                val h = heights[st.pop()]
                val left = if (st.isEmpty()) -1 else st.peek()
                best = maxOf(best, h * (i - left - 1))
            }
            st.push(i)
        }
        return best
    }
}
