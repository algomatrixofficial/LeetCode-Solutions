/*
Brute Force

class Solution {
  double extremumRatioSum(List<int> nums) {
    int n = nums.length;
    double total = 0;
    for (int i = 0; i < n; i++)
      for (int j = i; j < n; j++) {
        int mx = nums[i], mn = nums[i];
        for (int k = i; k <= j; k++) {
          if (nums[k] > mx) mx = nums[k];
          if (nums[k] < mn) mn = nums[k];
        }
        total += mx / mn;
      }
    return total;
  }
}
*/

class Solution {
  double extremumRatioSum(List<int> nums) {
    int n = nums.length;
    double total = 0;
    for (int i = 0; i < n; i++) {
      int mx = nums[i], mn = nums[i];
      for (int j = i; j < n; j++) {
        if (nums[j] > mx) mx = nums[j];
        if (nums[j] < mn) mn = nums[j];
        total += mx / mn;
      }
    }
    return total;
  }
}
