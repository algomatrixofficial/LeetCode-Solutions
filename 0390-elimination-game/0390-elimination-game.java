/*
Brute Force

class Solution {
    public int lastRemaining(int n) {
        List<Integer> v = new ArrayList<>();
        for (int i = 1; i <= n; i++) v.add(i);
        boolean left = true;
        while (v.size() > 1) {
            List<Integer> next = new ArrayList<>();
            if (left) {
                for (int i = 1; i < v.size(); i += 2) next.add(v.get(i));
            } else {
                for (int i = v.size() - 2; i >= 0; i -= 2) next.add(v.get(i));
                Collections.reverse(next);
            }
            v = next;
            left = !left;
        }
        return v.get(0);
    }
}
*/

/*
Better Approach

class Solution {
    public int lastRemaining(int n) {
        if (n == 1) return 1;
        return 2 * (n / 2 + 1 - lastRemaining(n / 2));
    }
}
*/

class Solution {
    public int lastRemaining(int n) {
        int head = 1, step = 1, remaining = n;
        boolean left = true;
        while (remaining > 1) {
            if (left || remaining % 2 == 1) head += step;
            remaining /= 2;
            step *= 2;
            left = !left;
        }
        return head;
    }
}
