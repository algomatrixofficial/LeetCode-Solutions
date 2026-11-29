/*
Brute Force

public class Solution {
    public double MyPow(double x, int n) {
        long e = n;
        if (e < 0) {
            x = 1 / x;
            e = -e;
        }
        double ans = 1;
        for (long i = 0; i < e; i++) ans *= x;
        return ans;
    }
}
*/

/*
Better Approach

public class Solution {
    double Power(double x, long e) {
        if (e == 0) return 1;
        double half = Power(x, e / 2);
        return e % 2 == 1 ? half * half * x : half * half;
    }

    public double MyPow(double x, int n) {
        long e = n;
        if (e < 0) return 1 / Power(x, -e);
        return Power(x, e);
    }
}
*/

public class Solution {
    public double MyPow(double x, int n) {
        long e = n;
        bool neg = e < 0;
        if (neg) e = -e;
        double ans = 1;
        while (e > 0) {
            if ((e & 1) == 1) ans *= x;
            x *= x;
            e >>= 1;
        }
        return neg ? 1 / ans : ans;
    }
}
