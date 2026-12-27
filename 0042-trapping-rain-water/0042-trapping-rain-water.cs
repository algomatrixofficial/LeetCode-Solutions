/*
Brute Force

public class Solution {
    public int Trap(int[] height) {
        int n = height.Length, total = 0;
        for (int i = 0; i < n; i++) {
            int leftMax = 0, rightMax = 0;
            for (int j = 0; j <= i; j++) leftMax = Math.Max(leftMax, height[j]);
            for (int j = i; j < n; j++) rightMax = Math.Max(rightMax, height[j]);
            total += Math.Min(leftMax, rightMax) - height[i];
        }
        return total;
    }
}
*/

/*
Better Approach

public class Solution {
    public int Trap(int[] height) {
        int n = height.Length;
        int[] prefixMax = new int[n], suffixMax = new int[n];
        prefixMax[0] = height[0];
        for (int i = 1; i < n; i++) prefixMax[i] = Math.Max(prefixMax[i - 1], height[i]);
        suffixMax[n - 1] = height[n - 1];
        for (int i = n - 2; i >= 0; i--) suffixMax[i] = Math.Max(suffixMax[i + 1], height[i]);
        int total = 0;
        for (int i = 0; i < n; i++) total += Math.Min(prefixMax[i], suffixMax[i]) - height[i];
        return total;
    }
}
*/

public class Solution {
    public int Trap(int[] height) {
        int left = 0, right = height.Length - 1;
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
