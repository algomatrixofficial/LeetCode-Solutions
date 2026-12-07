/*
Brute Force

class Solution {
  int minOperations(List<int> nums) {
    var a = List<int>.from(nums);
    final n = a.length;
    var ops = 0;
    while (true) {
      var i = 0;
      while (i < n ~/ 2 && a[i] == a[n - 1 - i]) i++;
      if (i == n ~/ 2) return ops;
      final x = a[i], y = a[n - 1 - i];
      a = a.map((v) => v == x ? y : v).toList();
      ops++;
    }
  }
}
*/

/*
Better Approach

class Solution {
  int minOperations(List<int> nums) {
    final n = nums.length;
    final adj = <int, List<int>>{};
    for (var i = 0; i < n ~/ 2; i++) {
      final x = nums[i], y = nums[n - 1 - i];
      if (x == y) continue;
      adj.putIfAbsent(x, () => []).add(y);
      adj.putIfAbsent(y, () => []).add(x);
    }
    final seen = <int>{};
    var ops = 0;
    for (final start in adj.keys) {
      if (!seen.add(start)) continue;
      final stack = [start];
      var size = 0;
      while (stack.isNotEmpty) {
        final v = stack.removeLast();
        size++;
        for (final w in adj[v]!) {
          if (seen.add(w)) stack.add(w);
        }
      }
      ops += size - 1;
    }
    return ops;
  }
}
*/

class Solution {
  final parent = <int, int>{};

  int find(int x) {
    parent.putIfAbsent(x, () => x);
    while (parent[x] != x) {
      parent[x] = parent[parent[x]!]!;
      x = parent[x]!;
    }
    return x;
  }

  int minOperations(List<int> nums) {
    final n = nums.length;
    var ops = 0;
    for (var i = 0; i < n ~/ 2; i++) {
      final a = find(nums[i]), b = find(nums[n - 1 - i]);
      if (a != b) {
        parent[a] = b;
        ops++;
      }
    }
    return ops;
  }
}
