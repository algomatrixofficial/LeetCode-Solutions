/*
Brute Force

class Solution {
public:
    int lastRemaining(int n) {
        vector<int> v;
        for (int i = 1; i <= n; i++) v.push_back(i);
        bool left = true;
        while (v.size() > 1) {
            vector<int> next;
            if (left) {
                for (int i = 1; i < v.size(); i += 2) next.push_back(v[i]);
            } else {
                for (int i = v.size() - 2; i >= 0; i -= 2) next.push_back(v[i]);
                reverse(next.begin(), next.end());
            }
            v = next;
            left = !left;
        }
        return v[0];
    }
};
*/

/*
Better Approach

class Solution {
public:
    int lastRemaining(int n) {
        if (n == 1) return 1;
        return 2 * (n / 2 + 1 - lastRemaining(n / 2));
    }
};
*/

class Solution {
public:
    int lastRemaining(int n) {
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
};
