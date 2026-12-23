/*
Brute Force

class Solution {
public:
    char findKthBit(int n, int k) {
        string s = "0";
        for (int i = 2; i <= n; i++) {
            string inv = s;
            for (char& c : inv) c = c == '0' ? '1' : '0';
            reverse(inv.begin(), inv.end());
            s = s + "1" + inv;
        }
        return s[k - 1];
    }
};
*/

/*
Better Approach

class Solution {
public:
    char findKthBit(int n, int k) {
        if (n == 1) return '0';
        int mid = 1 << (n - 1);
        if (k == mid) return '1';
        if (k < mid) return findKthBit(n - 1, k);
        char c = findKthBit(n - 1, 2 * mid - k);
        return c == '0' ? '1' : '0';
    }
};
*/

class Solution {
public:
    char findKthBit(int n, int k) {
        if (k & 1) return '0' + ((k >> 1) & 1);
        int odd = k / (k & -k);
        return '0' + (1 - ((odd >> 1) & 1));
    }
};
