/*
Brute Force

class Solution {
  int largestRectangleArea(List<int> heights) {
    int n = heights.length, best = 0;
    for (int i = 0; i < n; i++) {
      int h = heights[i];
      for (int j = i; j < n; j++) {
        if (heights[j] < h) h = heights[j];
        if (h * (j - i + 1) > best) best = h * (j - i + 1);
      }
    }
    return best;
  }
}
*/

/*
Better Approach

class Solution {
  int largestRectangleArea(List<int> heights) {
    int n = heights.length;
    List<int> left = List.filled(n, -1), right = List.filled(n, n);
    List<int> st = [];
    for (int i = 0; i < n; i++) {
      while (st.isNotEmpty && heights[st.last] >= heights[i]) st.removeLast();
      left[i] = st.isEmpty ? -1 : st.last;
      st.add(i);
    }
    st.clear();
    for (int i = n - 1; i >= 0; i--) {
      while (st.isNotEmpty && heights[st.last] >= heights[i]) st.removeLast();
      right[i] = st.isEmpty ? n : st.last;
      st.add(i);
    }
    int best = 0;
    for (int i = 0; i < n; i++) {
      int area = heights[i] * (right[i] - left[i] - 1);
      if (area > best) best = area;
    }
    return best;
  }
}
*/

class Solution {
  int largestRectangleArea(List<int> heights) {
    int n = heights.length, best = 0;
    List<int> st = [];
    for (int i = 0; i <= n; i++) {
      int cur = i == n ? 0 : heights[i];
      while (st.isNotEmpty && heights[st.last] >= cur) {
        int h = heights[st.removeLast()];
        int left = st.isEmpty ? -1 : st.last;
        if (h * (i - left - 1) > best) best = h * (i - left - 1);
      }
      st.add(i);
    }
    return best;
  }
}
