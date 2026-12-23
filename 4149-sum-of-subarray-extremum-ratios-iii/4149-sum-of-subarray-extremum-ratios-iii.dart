/*
Brute Force

class Solution {
  int extremumRatioSum(List<int> nums) {
    int n = nums.length, total = 0;
    for (int i = 0; i < n; i++) {
      int mx = nums[i], mn = nums[i];
      for (int j = i; j < n; j++) {
        if (nums[j] > mx) mx = nums[j];
        if (nums[j] < mn) mn = nums[j];
        total += mn ~/ mx;
      }
    }
    return total;
  }
}
*/

class Solution {
  int extremumRatioSum(List<int> nums) {
    int total = 0, run = 0;
    for (int i = 0; i < nums.length; i++) {
      run = (i > 0 && nums[i] == nums[i - 1]) ? run + 1 : 1;
      total += run;
    }
    return total;
  }
}
