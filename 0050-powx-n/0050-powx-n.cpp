/*
Brute Force

class Solution {
public:
    double myPow(double x, int n) {
        long long e = n;
        if (e < 0) {
            x = 1 / x;
            e = -e;
        }
        double ans = 1;
        for (long long i = 0; i < e; i++) ans *= x;
        return ans;
    }
};
*/

/*
Better Approach

class Solution {
public:
    double power(double x, long long e) {
        if (e == 0) return 1;
        double half = power(x, e / 2);
        return e % 2 ? half * half * x : half * half;
    }

    double myPow(double x, int n) {
        long long e = n;
        if (e < 0) return 1 / power(x, -e);
        return power(x, e);
    }
};
*/

class Solution {
public:
    double myPow(double x, int n) {
        long long e = n;
        bool neg = e < 0;
        if (neg) e = -e;
        double ans = 1;
        while (e > 0) {
            if (e & 1) ans *= x;
            x *= x;
            e >>= 1;
        }
        return neg ? 1 / ans : ans;
    }
};
