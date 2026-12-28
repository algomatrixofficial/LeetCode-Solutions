/*
Brute Force

class Solution {
public:
    int largestRectangleArea(vector<int>& heights) {
        int n = heights.size(), best = 0;
        for (int i = 0; i < n; i++) {
            int h = INT_MAX;
            for (int j = i; j < n; j++) {
                h = min(h, heights[j]);
                best = max(best, h * (j - i + 1));
            }
        }
        return best;
    }
};
*/

/*
Better Approach

class Solution {
public:
    int largestRectangleArea(vector<int>& heights) {
        int n = heights.size();
        vector<int> left(n), right(n);
        stack<int> st;
        for (int i = 0; i < n; i++) {
            while (!st.empty() && heights[st.top()] >= heights[i]) st.pop();
            left[i] = st.empty() ? -1 : st.top();
            st.push(i);
        }
        while (!st.empty()) st.pop();
        for (int i = n - 1; i >= 0; i--) {
            while (!st.empty() && heights[st.top()] >= heights[i]) st.pop();
            right[i] = st.empty() ? n : st.top();
            st.push(i);
        }
        int best = 0;
        for (int i = 0; i < n; i++) best = max(best, heights[i] * (right[i] - left[i] - 1));
        return best;
    }
};
*/

class Solution {
public:
    int largestRectangleArea(vector<int>& heights) {
        int n = heights.size(), best = 0;
        stack<int> st;
        for (int i = 0; i <= n; i++) {
            int cur = i == n ? 0 : heights[i];
            while (!st.empty() && heights[st.top()] >= cur) {
                int h = heights[st.top()];
                st.pop();
                int left = st.empty() ? -1 : st.top();
                best = max(best, h * (i - left - 1));
            }
            st.push(i);
        }
        return best;
    }
};
