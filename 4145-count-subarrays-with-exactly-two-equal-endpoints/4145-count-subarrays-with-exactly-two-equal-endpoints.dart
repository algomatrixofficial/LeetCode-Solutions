/*
Brute Force

class Solution {
  int countSubarrays(List<int> nums) {
    int n = nums.length, count = 0;
    for (int i = 0; i < n; i++)
      for (int j = i + 1; j < n; j++)
        if (nums[j] == nums[i]) {
          count++;
          break;
        }
    return count;
  }
}
*/

class Solution {
  int countSubarrays(List<int> nums) {
    Set<int> seen = {};
    int count = 0;
    for (int x in nums) if (!seen.add(x)) count++;
    return count;
  }
}
