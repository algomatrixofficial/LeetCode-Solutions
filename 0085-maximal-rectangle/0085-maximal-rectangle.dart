/*
Brute Force

class Solution {
  int maximalRectangle(List<List<String>> matrix) {
    int m = matrix.length, n = matrix[0].length, best = 0;
    for (int r1 = 0; r1 < m; r1++)
      for (int c1 = 0; c1 < n; c1++)
        for (int r2 = r1; r2 < m; r2++)
          for (int c2 = c1; c2 < n; c2++) {
            bool ok = true;
            for (int r = r1; r <= r2 && ok; r++)
              for (int c = c1; c <= c2 && ok; c++)
                if (matrix[r][c] == "0") ok = false;
            if (ok && (r2 - r1 + 1) * (c2 - c1 + 1) > best) best = (r2 - r1 + 1) * (c2 - c1 + 1);
          }
    return best;
  }
}
*/

/*
Better Approach

class Solution {
  int maximalRectangle(List<List<String>> matrix) {
    int m = matrix.length, n = matrix[0].length, best = 0;
    List<List<int>> width = List.generate(m, (_) => List.filled(n, 0));
    for (int r = 0; r < m; r++)
      for (int c = 0; c < n; c++)
        if (matrix[r][c] == "1") width[r][c] = (c > 0 ? width[r][c - 1] : 0) + 1;
    for (int r = 0; r < m; r++)
      for (int c = 0; c < n; c++) {
        int w = 1 << 30;
        for (int k = r; k >= 0 && width[k][c] > 0; k--) {
          if (width[k][c] < w) w = width[k][c];
          if (w * (r - k + 1) > best) best = w * (r - k + 1);
        }
      }
    return best;
  }
}
*/

class Solution {
  int maximalRectangle(List<List<String>> matrix) {
    int n = matrix[0].length, best = 0;
    List<int> h = List.filled(n + 1, 0);
    for (List<String> row in matrix) {
      for (int c = 0; c < n; c++) h[c] = row[c] == "1" ? h[c] + 1 : 0;
      List<int> st = [];
      for (int i = 0; i <= n; i++) {
        while (st.isNotEmpty && h[st.last] >= h[i]) {
          int height = h[st.removeLast()];
          int left = st.isEmpty ? -1 : st.last;
          if (height * (i - left - 1) > best) best = height * (i - left - 1);
        }
        st.add(i);
      }
    }
    return best;
  }
}
