/*
Brute Force

class Solution {
public:
    int countDigitOne(int n) {
        int count = 0;
        for (int i = 1; i <= n; i++) {
            for (int x = i; x > 0; x /= 10) {
                if (x % 10 == 1) count++;
            }
        }
        return count;
    }
};
*/

/*
Better Approach

class Solution {
public:
    long long f(long long n) {
        if (n <= 0) return 0;
        if (n < 10) return 1;
        long long p = 1;
        while (p * 10 <= n) p *= 10;
        long long first = n / p, rest = n % p;
        long long lead = first == 1 ? rest + 1 : p;
        return lead + first * f(p - 1) + f(rest);
    }

    int countDigitOne(int n) {
        return f(n);
    }
};
*/

class Solution {
public:
    int countDigitOne(int n) {
        long long count = 0;
        for (long long m = 1; m <= n; m *= 10) {
            long long a = n / m, b = n % m;
            count += (a + 8) / 10 * m + (a % 10 == 1 ? b + 1 : 0);
        }
        return count;
    }
};
