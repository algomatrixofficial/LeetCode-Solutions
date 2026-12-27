/*
Brute Force

class Solution {
    public int maxLevel(int x, int fastRate, int slowRate, int t) {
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
    public int maxLevel(int x, int fastRate, int slowRate, int t) {
        int level = x;
        if (level < 70) {
            int k = Math.min(70 - level, t / fastRate);
            level += k;
            t -= k * fastRate;
        }
        if (level >= 70) level += Math.min(100 - level, t / slowRate);
        return level;
    }
}
