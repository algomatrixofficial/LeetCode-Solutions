/*
Brute Force

public class Solution {
    public char FindKthBit(int n, int k) {
        var s = new System.Text.StringBuilder("0");
        for (int i = 2; i <= n; i++) {
            var inv = new System.Text.StringBuilder();
            for (int j = s.Length - 1; j >= 0; j--) inv.Append(s[j] == '0' ? '1' : '0');
            s.Append('1').Append(inv);
        }
        return s[k - 1];
    }
}
*/

/*
Better Approach

public class Solution {
    public char FindKthBit(int n, int k) {
        if (n == 1) return '0';
        int mid = 1 << (n - 1);
        if (k == mid) return '1';
        if (k < mid) return FindKthBit(n - 1, k);
        return FindKthBit(n - 1, 2 * mid - k) == '0' ? '1' : '0';
    }
}
*/

public class Solution {
    public char FindKthBit(int n, int k) {
        if ((k & 1) == 1) return (char)('0' + ((k >> 1) & 1));
        int odd = k / (k & -k);
        return (char)('0' + (1 - ((odd >> 1) & 1)));
    }
}
