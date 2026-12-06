/*
Brute Force

class Solution {
  List<int> rearrangeArray(List<int> nums, int k) {
    final n = nums.length;
    final used = List<bool>.filled(n, false);
    final order = <int>[];
    bool build(int sum) {
      if (order.length == n) return true;
      for (var i = 0; i < n; i++) {
        if (used[i] || sum + nums[i] == k) continue;
        used[i] = true;
        order.add(nums[i]);
        if (build(sum + nums[i])) return true;
        order.removeLast();
        used[i] = false;
      }
      return false;
    }
    return build(0) ? order : [];
  }
}
*/

/*
Better Approach

class Solution {
  bool valid(List<int> a, int k) {
    var sum = 0;
    for (final x in a) {
      sum += x;
      if (sum == k) return false;
    }
    return true;
  }

  List<int> rearrangeArray(List<int> nums, int k) {
    final a = List<int>.from(nums)..sort();
    if (valid(a, k)) return a;
    final n = a.length;
    for (var i = 0; i < n; i++) {
      for (var j = i + 1; j < n; j++) {
        var t = a[i]; a[i] = a[j]; a[j] = t;
        if (valid(a, k)) return a;
        t = a[i]; a[i] = a[j]; a[j] = t;
      }
    }
    for (var j = 0; j < n; j++) {
      final b = List<int>.from(a);
      b.add(b.removeAt(j));
      if (valid(b, k)) return b;
    }
    return [];
  }
}
*/

class Solution {
  List<int> rearrangeArray(List<int> nums, int k) {
    final a = List<int>.from(nums)..sort();
    final n = a.length;
    if (a.fold<int>(0, (x, y) => x + y) == k) return [];
    var sum = 0;
    for (var i = 0; i < n; i++) {
      sum += a[i];
      if (sum > k) break;
      if (sum < k) continue;
      for (var j = i + 1; j < n; j++) {
        if (a[j] != a[i]) {
          final t = a[i]; a[i] = a[j]; a[j] = t;
          return a;
        }
      }
      for (var j = 0; j < i; j++) {
        if (a[j] != a[i]) {
          a.add(a.removeAt(j));
          return a;
        }
      }
      return [];
    }
    return a;
  }
}
