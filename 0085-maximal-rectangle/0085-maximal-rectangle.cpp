/*
Brute Force

class Solution {
public:
    int maximalRectangle(vector<vector<char>>& matrix) {
        int m = matrix.size(), n = matrix[0].size(), best = 0;
        for (int r1 = 0; r1 < m; r1++)
            for (int c1 = 0; c1 < n; c1++)
                for (int r2 = r1; r2 < m; r2++)
                    for (int c2 = c1; c2 < n; c2++) {
                        bool ok = true;
                        for (int r = r1; r <= r2 && ok; r++)
                            for (int c = c1; c <= c2 && ok; c++)
                                if (matrix[r][c] == '0') ok = false;
                        if (ok) best = max(best, (r2 - r1 + 1) * (c2 - c1 + 1));
                    }
        return best;
    }
};
*/

/*
Better Approach

class Solution {
public:
    int maximalRectangle(vector<vector<char>>& matrix) {
        int m = matrix.size(), n = matrix[0].size(), best = 0;
        vector<vector<int>> width(m, vector<int>(n, 0));
        for (int r = 0; r < m; r++)
            for (int c = 0; c < n; c++)
                if (matrix[r][c] == '1') width[r][c] = (c ? width[r][c - 1] : 0) + 1;
        for (int r = 0; r < m; r++)
            for (int c = 0; c < n; c++) {
                int w = INT_MAX;
                for (int k = r; k >= 0 && width[k][c] > 0; k--) {
                    w = min(w, width[k][c]);
                    best = max(best, w * (r - k + 1));
                }
            }
        return best;
    }
};
*/

class Solution {
public:
    int maximalRectangle(vector<vector<char>>& matrix) {
        int n = matrix[0].size(), best = 0;
        vector<int> h(n + 1, 0);
        for (auto& row : matrix) {
            for (int c = 0; c < n; c++) h[c] = row[c] == '1' ? h[c] + 1 : 0;
            stack<int> st;
            for (int i = 0; i <= n; i++) {
                while (!st.empty() && h[st.top()] >= h[i]) {
                    int height = h[st.top()];
                    st.pop();
                    int left = st.empty() ? -1 : st.top();
                    best = max(best, height * (i - left - 1));
                }
                st.push(i);
            }
        }
        return best;
    }
};
