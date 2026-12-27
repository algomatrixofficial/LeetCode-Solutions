/*
Brute Force

class Solution {
  int maxLevel(int x, int fastRate, int slowRate, int t) {
    int level = x;
    while (level < 100) {
      int cost = level < 70 ? fastRate : slowRate;
      if (t < cost) break;
      t -= cost;
      level++;
    }
    return level;
  }
}
*/

class Solution {
  int maxLevel(int x, int fastRate, int slowRate, int t) {
    int level = x;
    if (level < 70) {
      int k = t ~/ fastRate;
      if (k > 70 - level) k = 70 - level;
      level += k;
      t -= k * fastRate;
    }
    if (level >= 70) {
      int k = t ~/ slowRate;
      if (k > 100 - level) k = 100 - level;
      level += k;
    }
    return level;
  }
}
