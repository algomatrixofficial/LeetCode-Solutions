/*
Brute Force

public class Solution {
    public int MaximalRectangle(char[][] matrix) {
        int m = matrix.Length, n = matrix[0].Length, best = 0;
        for (int r1 = 0; r1 < m; r1++)
            for (int c1 = 0; c1 < n; c1++)
                for (int r2 = r1; r2 < m; r2++)
                    for (int c2 = c1; c2 < n; c2++) {
                        bool ok = true;
                        for (int r = r1; r <= r2 && ok; r++)
                            for (int c = c1; c <= c2 && ok; c++)
                                if (matrix[r][c] == '0') ok = false;
                        if (ok) best = Math.Max(best, (r2 - r1 + 1) * (c2 - c1 + 1));
                    }
        return best;
    }
}
*/

/*
Better Approach

public class Solution {
    public int MaximalRectangle(char[][] matrix) {
        int m = matrix.Length, n = matrix[0].Length, best = 0;
        int[,] width = new int[m, n];
        for (int r = 0; r < m; r++)
            for (int c = 0; c < n; c++)
                if (matrix[r][c] == '1') width[r, c] = (c > 0 ? width[r, c - 1] : 0) + 1;
        for (int r = 0; r < m; r++)
            for (int c = 0; c < n; c++) {
                int w = int.MaxValue;
                for (int k = r; k >= 0 && width[k, c] > 0; k--) {
                    w = Math.Min(w, width[k, c]);
                    best = Math.Max(best, w * (r - k + 1));
                }
            }
        return best;
    }
}
*/

public class Solution {
    public int MaximalRectangle(char[][] matrix) {
        int n = matrix[0].Length, best = 0;
        int[] h = new int[n + 1];
        foreach (char[] row in matrix) {
            for (int c = 0; c < n; c++) h[c] = row[c] == '1' ? h[c] + 1 : 0;
            var st = new Stack<int>();
            for (int i = 0; i <= n; i++) {
                while (st.Count > 0 && h[st.Peek()] >= h[i]) {
                    int height = h[st.Pop()];
                    int left = st.Count == 0 ? -1 : st.Peek();
                    best = Math.Max(best, height * (i - left - 1));
                }
                st.Push(i);
            }
        }
        return best;
    }
}
