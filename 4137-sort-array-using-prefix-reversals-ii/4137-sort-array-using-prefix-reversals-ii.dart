/*
Brute Force

class Solution {
  int sortArray(List<int> nums, List<int> pre, List<int> cost) {
    final start = nums.join(','), goal = (List<int>.from(nums)..sort()).join(',');
    const inf = 1 << 62;
    final dist = <String, int>{start: inf};
    final states = [start];
    for (var idx = 0; idx < states.length; idx++) {
      final s = states[idx].split(',');
      for (final p in pre) {
        final t = [...s.sublist(0, p).reversed, ...s.sublist(p)].join(',');
        if (!dist.containsKey(t)) {
          dist[t] = inf;
          states.add(t);
        }
      }
    }
    if (!dist.containsKey(goal)) return -1;
    dist[start] = 0;
    var changed = true;
    while (changed) {
      changed = false;
      for (final key in states) {
        if (dist[key] == inf) continue;
        final s = key.split(',');
        for (var k = 0; k < pre.length; k++) {
          final t = [...s.sublist(0, pre[k]).reversed, ...s.sublist(pre[k])].join(',');
          if (dist[key]! + cost[k] < dist[t]!) {
            dist[t] = dist[key]! + cost[k];
            changed = true;
          }
        }
      }
    }
    return dist[goal]!;
  }
}
*/

/*
Better Approach

class Solution {
  int sortArray(List<int> nums, List<int> pre, List<int> cost) {
    final start = nums.join(','), goal = (List<int>.from(nums)..sort()).join(',');
    final heap = <List<Object>>[[0, start]];
    void push(List<Object> item) {
      heap.add(item);
      var i = heap.length - 1;
      while (i > 0) {
        final p = (i - 1) ~/ 2;
        if ((heap[p][0] as int) <= (heap[i][0] as int)) break;
        final t = heap[p];
        heap[p] = heap[i];
        heap[i] = t;
        i = p;
      }
    }
    List<Object> pop() {
      final top = heap[0];
      final last = heap.removeLast();
      if (heap.isNotEmpty) {
        heap[0] = last;
        var i = 0;
        while (true) {
          final l = 2 * i + 1, r = l + 1;
          var m = i;
          if (l < heap.length && (heap[l][0] as int) < (heap[m][0] as int)) m = l;
          if (r < heap.length && (heap[r][0] as int) < (heap[m][0] as int)) m = r;
          if (m == i) break;
          final t = heap[m];
          heap[m] = heap[i];
          heap[i] = t;
          i = m;
        }
      }
      return top;
    }
    final dist = <String, int>{start: 0};
    while (heap.isNotEmpty) {
      final top = pop();
      final d = top[0] as int, key = top[1] as String;
      if (key == goal) return d;
      if (d > dist[key]!) continue;
      final s = key.split(',');
      for (var k = 0; k < pre.length; k++) {
        final t = [...s.sublist(0, pre[k]).reversed, ...s.sublist(pre[k])].join(',');
        final nd = d + cost[k];
        if (!dist.containsKey(t) || nd < dist[t]!) {
          dist[t] = nd;
          push([nd, t]);
        }
      }
    }
    return -1;
  }
}
*/

class Solution {
  int flip(int s, int p) {
    final low = s & ((1 << (3 * p)) - 1);
    var res = s ^ low;
    for (var i = 0; i < p; i++) {
      res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i));
    }
    return res;
  }

  int sortArray(List<int> nums, List<int> pre, List<int> cost) {
    var start = 0, goal = 0;
    for (var i = 0; i < nums.length; i++) {
      start |= nums[i] << (3 * i);
      goal |= i << (3 * i);
    }
    final heap = <List<int>>[[0, start]];
    void push(List<int> item) {
      heap.add(item);
      var i = heap.length - 1;
      while (i > 0) {
        final p = (i - 1) ~/ 2;
        if (heap[p][0] <= heap[i][0]) break;
        final t = heap[p];
        heap[p] = heap[i];
        heap[i] = t;
        i = p;
      }
    }
    List<int> pop() {
      final top = heap[0];
      final last = heap.removeLast();
      if (heap.isNotEmpty) {
        heap[0] = last;
        var i = 0;
        while (true) {
          final l = 2 * i + 1, r = l + 1;
          var m = i;
          if (l < heap.length && heap[l][0] < heap[m][0]) m = l;
          if (r < heap.length && heap[r][0] < heap[m][0]) m = r;
          if (m == i) break;
          final t = heap[m];
          heap[m] = heap[i];
          heap[i] = t;
          i = m;
        }
      }
      return top;
    }
    final dist = <int, int>{start: 0};
    while (heap.isNotEmpty) {
      final top = pop();
      final d = top[0], s = top[1];
      if (s == goal) return d;
      if (d > dist[s]!) continue;
      for (var k = 0; k < pre.length; k++) {
        final t = flip(s, pre[k]);
        final nd = d + cost[k];
        if (!dist.containsKey(t) || nd < dist[t]!) {
          dist[t] = nd;
          push([nd, t]);
        }
      }
    }
    return -1;
  }
}
