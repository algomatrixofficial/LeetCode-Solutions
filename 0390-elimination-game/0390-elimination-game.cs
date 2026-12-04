/*
Brute Force

public class Solution {
    public int LastRemaining(int n) {
        var v = new List<int>();
        for (int i = 1; i <= n; i++) v.Add(i);
        bool left = true;
        while (v.Count > 1) {
            var next = new List<int>();
            if (left) {
                for (int i = 1; i < v.Count; i += 2) next.Add(v[i]);
            } else {
                for (int i = v.Count - 2; i >= 0; i -= 2) next.Add(v[i]);
                next.Reverse();
            }
            v = next;
            left = !left;
        }
        return v[0];
    }
}
*/

/*
Better Approach

public class Solution {
    public int LastRemaining(int n) {
        if (n == 1) return 1;
        return 2 * (n / 2 + 1 - LastRemaining(n / 2));
    }
}
*/

public class Solution {
    public int LastRemaining(int n) {
        int head = 1, step = 1, remaining = n;
        bool left = true;
        while (remaining > 1) {
            if (left || remaining % 2 == 1) head += step;
            remaining /= 2;
            step *= 2;
            left = !left;
        }
        return head;
    }
}
