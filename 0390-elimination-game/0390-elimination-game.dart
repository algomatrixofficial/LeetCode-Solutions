/*
Brute Force

class Solution {
  int lastRemaining(int n) {
    List<int> v = List.generate(n, (i) => i + 1);
    bool left = true;
    while (v.length > 1) {
      int start = (left || v.length % 2 == 1) ? 1 : 0;
      List<int> next = [];
      for (int i = start; i < v.length; i += 2) next.add(v[i]);
      v = next;
      left = !left;
    }
    return v[0];
  }
}
*/

/*
Better Approach

class Solution {
  int lastRemaining(int n) {
    if (n == 1) return 1;
    return 2 * (n ~/ 2 + 1 - lastRemaining(n ~/ 2));
  }
}
*/

class Solution {
  int lastRemaining(int n) {
    int head = 1, step = 1, remaining = n;
    bool left = true;
    while (remaining > 1) {
      if (left || remaining % 2 == 1) head += step;
      remaining ~/= 2;
      step *= 2;
      left = !left;
    }
    return head;
  }
}
