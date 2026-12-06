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

class Solution {
  int longestMirrorSubsequence(List<int> nums) {
    final n = nums.length, w = 26 * 1001;
    final pre = List<bool>.filled((n + 1) * w, false);
    final suf = List<bool>.filled((n + 1) * w, false);
    pre[500] = true;
    suf[n * w + 500] = true;
    for (var i = 0; i < n; i++) {
      final x = nums[i], a = i * w, b = (i + 1) * w;
      for (var k = 0; k < 26; k++) {
        for (var s = 0; s <= 1000; s++) {
          final p = s - x;
          pre[b + k * 1001 + s] = pre[a + k * 1001 + s] || (k > 0 && p >= 0 && p <= 1000 && pre[a + (k - 1) * 1001 + p]);
        }
      }
    }
    for (var i = n - 1; i >= 0; i--) {
      final x = nums[i], a = (i + 1) * w, b = i * w;
      for (var k = 0; k < 26; k++) {
        for (var s = 0; s <= 1000; s++) {
          final p = s - x;
          suf[b + k * 1001 + s] = suf[a + k * 1001 + s] || (k > 0 && p >= 0 && p <= 1000 && suf[a + (k - 1) * 1001 + p]);
        }
      }
    }
    var best = 1;
    for (var b = 0; b <= n; b++) {
      for (var k = 1; k < 26; k++) {
        for (var s = 0; s <= 1000; s++) {
          if (pre[b * w + k * 1001 + s] && suf[b * w + k * 1001 + s] && 2 * k > best) best = 2 * k;
        }
      }
    }
    for (var p = 0; p < n; p++) {
      for (var k = 1; k < 26; k++) {
        for (var s = 0; s <= 1000; s++) {
          if (pre[p * w + k * 1001 + s] && suf[(p + 1) * w + k * 1001 + s] && 2 * k + 1 > best) best = 2 * k + 1;
        }
      }
    }
    return best;
  }
}
