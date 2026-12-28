/*
Brute Force

class Solution {
    public int maximalRectangle(char[][] matrix) {
        int m = matrix.length, n = matrix[0].length, best = 0;
        for (int r1 = 0; r1 < m; r1++)
            for (int c1 = 0; c1 < n; c1++)
                for (int r2 = r1; r2 < m; r2++)
                    for (int c2 = c1; c2 < n; c2++) {
                        boolean ok = true;
                        for (int r = r1; r <= r2 && ok; r++)
                            for (int c = c1; c <= c2 && ok; c++)
                                if (matrix[r][c] == '0') ok = false;
                        if (ok) best = Math.max(best, (r2 - r1 + 1) * (c2 - c1 + 1));
                    }
        return best;
    }
}
*/

/*
Better Approach

class Solution {
    public int maximalRectangle(char[][] matrix) {
        int m = matrix.length, n = matrix[0].length, best = 0;
        int[][] width = new int[m][n];
        for (int r = 0; r < m; r++)
            for (int c = 0; c < n; c++)
                if (matrix[r][c] == '1') width[r][c] = (c > 0 ? width[r][c - 1] : 0) + 1;
        for (int r = 0; r < m; r++)
            for (int c = 0; c < n; c++) {
                int w = Integer.MAX_VALUE;
                for (int k = r; k >= 0 && width[k][c] > 0; k--) {
                    w = Math.min(w, width[k][c]);
                    best = Math.max(best, w * (r - k + 1));
                }
            }
        return best;
    }
}
*/

class Solution {
    public int maximalRectangle(char[][] matrix) {
        int n = matrix[0].length, best = 0;
        int[] h = new int[n + 1];
        for (char[] row : matrix) {
            for (int c = 0; c < n; c++) h[c] = row[c] == '1' ? h[c] + 1 : 0;
            Deque<Integer> st = new ArrayDeque<>();
            for (int i = 0; i <= n; i++) {
                while (!st.isEmpty() && h[st.peek()] >= h[i]) {
                    int height = h[st.pop()];
                    int left = st.isEmpty() ? -1 : st.peek();
                    best = Math.max(best, height * (i - left - 1));
                }
                st.push(i);
            }
        }
        return best;
    }
}
