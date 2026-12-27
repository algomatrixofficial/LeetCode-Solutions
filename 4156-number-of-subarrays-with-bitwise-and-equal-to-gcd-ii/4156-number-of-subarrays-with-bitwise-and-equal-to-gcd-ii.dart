/*
Brute Force

class Solution {
  List<int> countSubarrays(List<int> nums, List<List<int>> queries) {
    List<int> ans = [];
    for (List<int> q in queries) {
      int count = 0;
      for (int i = q[0]; i <= q[1]; i++) {
        int a = nums[i], g = nums[i];
        for (int j = i; j <= q[1]; j++) {
          a &= nums[j];
          g = g.gcd(nums[j]);
          if (a == g) count++;
        }
      }
      ans.add(count);
    }
    return ans;
  }
}
*/

class Solution {
  List<int> countSubarrays(List<int> nums, List<List<int>> queries) {
    int n = nums.length;
    List<int> b1 = List.filled(n + 2, 0), b2 = List.filled(n + 2, 0);
    void add(List<int> b, int i, int v) {
      for (i++; i <= n + 1; i += i & -i) b[i] += v;
    }
    int prefixSum(int i) {
      if (i < 0) return 0;
      int s1 = 0, s2 = 0;
      for (int j = i + 1; j > 0; j -= j & -j) {
        s1 += b1[j];
        s2 += b2[j];
      }
      return s1 * (i + 1) - s2;
    }
    List<List<int>> byRight = List.generate(n, (_) => []);
    for (int k = 0; k < queries.length; k++) byRight[queries[k][1]].add(k);
    List<int> ans = List.filled(queries.length, 0);
    List<List<int>> groups = [];
    for (int j = 0; j < n; j++) {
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
        if (gr[0] == gr[1]) {
          add(b1, gr[2], 1);
          add(b1, gr[3] + 1, -1);
          add(b2, gr[2], gr[2]);
          add(b2, gr[3] + 1, -(gr[3] + 1));
        }
      }
      for (int k in byRight[j]) ans[k] = prefixSum(j) - prefixSum(queries[k][0] - 1);
    }
    return ans;
  }
}
