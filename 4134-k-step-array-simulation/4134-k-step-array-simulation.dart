/*
Brute Force

class Solution {
  List<int> simulateArray(List<int> nums, int k) {
    var a = List<int>.from(nums);
    final n = a.length;
    for (var step = 0; step < k; step++) {
      final updated = List<int>.from(a);
      for (var i = 0; i < n; i++) {
        if (i > 0 && a[i] > a[i - 1]) updated[i]++;
        if (i < n - 1 && a[i] <= a[i + 1]) updated[i]--;
      }
      a = updated;
    }
    return a;
  }
}
*/

/*
Better Approach

class Solution {
  List<int> simulateArray(List<int> nums, int k) {
    final n = nums.length;
    var cur = List<int>.from(nums), nxt = List<int>.filled(n, 0);
    for (var step = 0; step < k; step++) {
      for (var i = 0; i < n; i++) {
        var d = 0;
        if (i > 0 && cur[i] > cur[i - 1]) d++;
        if (i < n - 1 && cur[i] <= cur[i + 1]) d--;
        nxt[i] = cur[i] + d;
      }
      final t = cur;
      cur = nxt;
      nxt = t;
    }
    return cur;
  }
}
*/

class Solution {
  List<int> simulateArray(List<int> nums, int k) {
    final a = List<int>.from(nums);
    final n = a.length;
    for (var step = 0; step < k; step++) {
      var prev = a[0];
      for (var i = 0; i < n; i++) {
        final cur = a[i];
        var d = 0;
        if (i > 0 && cur > prev) d++;
        if (i < n - 1 && cur <= a[i + 1]) d--;
        prev = cur;
        a[i] = cur + d;
      }
    }
    return a;
  }
}
