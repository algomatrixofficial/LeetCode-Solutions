/*
Brute Force

class Solution {
    public int trap(int[] height) {
        int n = height.length, total = 0;
        for (int i = 0; i < n; i++) {
            int leftMax = 0, rightMax = 0;
            for (int j = 0; j <= i; j++) leftMax = Math.max(leftMax, height[j]);
            for (int j = i; j < n; j++) rightMax = Math.max(rightMax, height[j]);
            total += Math.min(leftMax, rightMax) - height[i];
        }
        return total;
    }
}
*/

/*
Better Approach

class Solution {
    public int trap(int[] height) {
        int n = height.length;
        int[] prefixMax = new int[n], suffixMax = new int[n];
        prefixMax[0] = height[0];
        for (int i = 1; i < n; i++) prefixMax[i] = Math.max(prefixMax[i - 1], height[i]);
        suffixMax[n - 1] = height[n - 1];
        for (int i = n - 2; i >= 0; i--) suffixMax[i] = Math.max(suffixMax[i + 1], height[i]);
        int total = 0;
        for (int i = 0; i < n; i++) total += Math.min(prefixMax[i], suffixMax[i]) - height[i];
        return total;
    }
}
*/

class Solution {
    public int trap(int[] height) {
        int left = 0, right = height.length - 1;
        int leftMax = 0, rightMax = 0, total = 0;
        while (left < right) {
            if (height[left] <= height[right]) {
                if (leftMax > height[left]) total += leftMax - height[left];
                else leftMax = height[left];
                left++;
            } else {
                if (rightMax > height[right]) total += rightMax - height[right];
                else rightMax = height[right];
                right--;
            }
        }
        return total;
    }
}
