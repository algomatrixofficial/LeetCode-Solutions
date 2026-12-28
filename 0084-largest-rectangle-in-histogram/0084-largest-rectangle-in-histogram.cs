/*
Brute Force

public class Solution {
    public int LargestRectangleArea(int[] heights) {
        int n = heights.Length, best = 0;
        for (int i = 0; i < n; i++) {
            int h = int.MaxValue;
            for (int j = i; j < n; j++) {
                h = Math.Min(h, heights[j]);
                best = Math.Max(best, h * (j - i + 1));
            }
        }
        return best;
    }
}
*/

/*
Better Approach

public class Solution {
    public int LargestRectangleArea(int[] heights) {
        int n = heights.Length;
        int[] left = new int[n], right = new int[n];
        var st = new Stack<int>();
        for (int i = 0; i < n; i++) {
            while (st.Count > 0 && heights[st.Peek()] >= heights[i]) st.Pop();
            left[i] = st.Count == 0 ? -1 : st.Peek();
            st.Push(i);
        }
        st.Clear();
        for (int i = n - 1; i >= 0; i--) {
            while (st.Count > 0 && heights[st.Peek()] >= heights[i]) st.Pop();
            right[i] = st.Count == 0 ? n : st.Peek();
            st.Push(i);
        }
        int best = 0;
        for (int i = 0; i < n; i++) best = Math.Max(best, heights[i] * (right[i] - left[i] - 1));
        return best;
    }
}
*/

public class Solution {
    public int LargestRectangleArea(int[] heights) {
        int n = heights.Length, best = 0;
        var st = new Stack<int>();
        for (int i = 0; i <= n; i++) {
            int cur = i == n ? 0 : heights[i];
            while (st.Count > 0 && heights[st.Peek()] >= cur) {
                int h = heights[st.Pop()];
                int left = st.Count == 0 ? -1 : st.Peek();
                best = Math.Max(best, h * (i - left - 1));
            }
            st.Push(i);
        }
        return best;
    }
}
