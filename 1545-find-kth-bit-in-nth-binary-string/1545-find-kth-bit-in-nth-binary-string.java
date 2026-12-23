/*
Brute Force

class Solution {
    public char findKthBit(int n, int k) {
        StringBuilder s = new StringBuilder("0");
        for (int i = 2; i <= n; i++) {
            StringBuilder inv = new StringBuilder();
            for (int j = s.length() - 1; j >= 0; j--) inv.append(s.charAt(j) == '0' ? '1' : '0');
            s.append('1').append(inv);
        }
        return s.charAt(k - 1);
    }
}
*/

/*
Better Approach

class Solution {
    public char findKthBit(int n, int k) {
        if (n == 1) return '0';
        int mid = 1 << (n - 1);
        if (k == mid) return '1';
        if (k < mid) return findKthBit(n - 1, k);
        return findKthBit(n - 1, 2 * mid - k) == '0' ? '1' : '0';
    }
}
*/

class Solution {
    public char findKthBit(int n, int k) {
        if ((k & 1) == 1) return (char) ('0' + ((k >> 1) & 1));
        int odd = k / (k & -k);
        return (char) ('0' + (1 - ((odd >> 1) & 1)));
    }
}
