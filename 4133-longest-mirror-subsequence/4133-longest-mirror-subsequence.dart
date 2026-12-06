/*
Brute Force

class Solution {
  int longestMirrorSubsequence(List<int> nums) {
    final n = nums.length;
    var best = 0;
    for (var mask = 1; mask < (1 << n); mask++) {
      final seq = <int>[];
      for (var i = 0; i < n; i++) {
        if ((mask >> i) & 1 == 1) seq.add(nums[i]);
      }
      final m = seq.length, half = m ~/ 2;
      var left = 0, right = 0;
      for (var i = 0; i < half; i++) {
        left += seq[i];
        right += seq[m - 1 - i];
      }
      if (left == right && m > best) best = m;
    }
    return best;
  }
}
*/

/*
Better Approach

class Solution {
  List<List<bool>> reach(List<int> nums, int from, int to) {
    final dp = List.generate(26, (_) => List<bool>.filled(1001, false));
    dp[0][500] = true;
    for (var i = from; i < to; i++) {
      final x = nums[i];
      for (var k = 25; k >= 1; k--) {
        for (var s = 0; s <= 1000; s++) {
          if (dp[k - 1][s] && s + x >= 0 && s + x <= 1000) dp[k][s + x] = true;
        }
      }
    }
    return dp;
  }

  int longestMirrorSubsequence(List<int> nums) {
    final n = nums.length;
    var best = 1;
    for (var b = 0; b <= n; b++) {
      final left = reach(nums, 0, b), right = reach(nums, b, n);
      for (var k = 1; k < 26; k++) {
        for (var s = 0; s <= 1000; s++) {
          if (left[k][s] && right[k][s] && 2 * k > best) best = 2 * k;
        }
      }
    }
    for (var p = 0; p < n; p++) {
      final left = reach(nums, 0, p), right = reach(nums, p + 1, n);
      for (var k = 1; k < 26; k++) {
        for (var s = 0; s <= 1000; s++) {
          if (left[k][s] && right[k][s] && 2 * k + 1 > best) best = 2 * k + 1;
        }
      }
    }
    return best;
  }
}
*/

import 'dart:typed_data';

class Solution {
  int longestMirrorSubsequence(List<int> nums) {
    final n = nums.length, K = n ~/ 2 + 1, W = 1001, R = K * W;
    final pre = Uint8List((n + 1) * R), suf = Uint8List((n + 1) * R);
    pre[500] = 1;
    suf[n * R + 500] = 1;
    for (var i = 0; i < n; i++) {
      final x = nums[i], a = i * R, b = (i + 1) * R;
      pre.setRange(b, b + R, pre, a);
      for (var k = 1; k < K && k <= i + 1; k++) {
        final hi = 500 + 20 * (k - 1);
        for (var s = 500 - 20 * (k - 1); s <= hi; s++) {
          if (pre[a + (k - 1) * W + s] == 1) pre[b + k * W + s + x] = 1;
        }
      }
    }
    for (var i = n - 1; i >= 0; i--) {
      final x = nums[i], a = (i + 1) * R, b = i * R;
      suf.setRange(b, b + R, suf, a);
      for (var k = 1; k < K && k <= n - i; k++) {
        final hi = 500 + 20 * (k - 1);
        for (var s = 500 - 20 * (k - 1); s <= hi; s++) {
          if (suf[a + (k - 1) * W + s] == 1) suf[b + k * W + s + x] = 1;
        }
      }
    }
    var best = 1;
    for (var b = 0; b <= n; b++) {
      for (var k = 1; k < K; k++) {
        for (var s = 500 - 20 * k; s <= 500 + 20 * k; s++) {
          if (pre[b * R + k * W + s] == 1 && suf[b * R + k * W + s] == 1 && 2 * k > best) best = 2 * k;
        }
      }
    }
    for (var p = 0; p < n; p++) {
      for (var k = 1; k < K; k++) {
        for (var s = 500 - 20 * k; s <= 500 + 20 * k; s++) {
          if (pre[p * R + k * W + s] == 1 && suf[(p + 1) * R + k * W + s] == 1 && 2 * k + 1 > best) best = 2 * k + 1;
        }
      }
    }
    return best;
  }
}
