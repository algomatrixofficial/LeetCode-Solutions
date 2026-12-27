/*
Brute Force

class Solution {
  int countSubarrays(List<int> nums) {
    int n = nums.length;
    int count = 0;
    for (int i = 0; i < n; i++) {
      int a = nums[i], g = nums[i];
      for (int j = i; j < n; j++) {
        a &= nums[j];
        g = g.gcd(nums[j]);
        if (a == g) count++;
      }
    }
    return count;
  }
}
*/

class Solution {
  int countSubarrays(List<int> nums) {
    List<List<int>> groups = [];
    int count = 0;
    for (int j = 0; j < nums.length; j++) {
      int x = nums[j];
      List<List<int>> next = [];
      for (List<int> gr in groups) {
        int a = gr[0] & x, g = gr[1].gcd(x);
        if (next.isNotEmpty && next.last[0] == a && next.last[1] == g) {
          next.last[3] = gr[3];
        } else {
          next.add([a, g, gr[2], gr[3]]);
        }
      }
      if (next.isNotEmpty && next.last[0] == x && next.last[1] == x) {
        next.last[3] = j;
      } else {
        next.add([x, x, j, j]);
      }
      groups = next;
      for (List<int> gr in groups) {
        if (gr[0] == gr[1]) count += gr[3] - gr[2] + 1;
      }
    }
    return count;
  }
}
