/*
Brute Force

class Solution {
  int trap(List<int> height) {
    int n = height.length, total = 0;
    for (int i = 0; i < n; i++) {
      int leftMax = 0, rightMax = 0;
      for (int j = 0; j <= i; j++) if (height[j] > leftMax) leftMax = height[j];
      for (int j = i; j < n; j++) if (height[j] > rightMax) rightMax = height[j];
      total += (leftMax < rightMax ? leftMax : rightMax) - height[i];
    }
    return total;
  }
}
*/

/*
Better Approach

class Solution {
  int trap(List<int> height) {
    int n = height.length;
    List<int> prefixMax = List.filled(n, 0), suffixMax = List.filled(n, 0);
    prefixMax[0] = height[0];
    for (int i = 1; i < n; i++) prefixMax[i] = prefixMax[i - 1] > height[i] ? prefixMax[i - 1] : height[i];
    suffixMax[n - 1] = height[n - 1];
    for (int i = n - 2; i >= 0; i--) suffixMax[i] = suffixMax[i + 1] > height[i] ? suffixMax[i + 1] : height[i];
    int total = 0;
    for (int i = 0; i < n; i++) total += (prefixMax[i] < suffixMax[i] ? prefixMax[i] : suffixMax[i]) - height[i];
    return total;
  }
}
*/

class Solution {
  int trap(List<int> height) {
    int left = 0, right = height.length - 1;
    int leftMax = 0, rightMax = 0, total = 0;
    while (left < right) {
      if (height[left] <= height[right]) {
        if (leftMax > height[left]) {
          total += leftMax - height[left];
        } else {
          leftMax = height[left];
        }
        left++;
      } else {
        if (rightMax > height[right]) {
          total += rightMax - height[right];
        } else {
          rightMax = height[right];
        }
        right--;
      }
    }
    return total;
  }
}
