/*
Brute Force

public class Solution {
    public int CountDigitOne(int n) {
        int count = 0;
        for (int i = 1; i <= n; i++) {
            for (int x = i; x > 0; x /= 10) {
                if (x % 10 == 1) count++;
            }
        }
        return count;
    }
}
*/

/*
Better Approach

public class Solution {
    long F(long n) {
        if (n <= 0) return 0;
        if (n < 10) return 1;
        long p = 1;
        while (p * 10 <= n) p *= 10;
        long first = n / p, rest = n % p;
        long lead = first == 1 ? rest + 1 : p;
        return lead + first * F(p - 1) + F(rest);
    }

    public int CountDigitOne(int n) {
        return (int) F(n);
    }
}
*/

public class Solution {
    public int CountDigitOne(int n) {
        long count = 0;
        for (long m = 1; m <= n; m *= 10) {
            long a = n / m, b = n % m;
            count += (a + 8) / 10 * m + (a % 10 == 1 ? b + 1 : 0);
        }
        return (int) count;
    }
}
