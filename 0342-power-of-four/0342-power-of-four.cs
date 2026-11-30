/*
Brute Force

public class Solution {
    public bool IsPowerOfFour(int n) {
        if (n <= 0) return false;
        while (n % 4 == 0) n /= 4;
        return n == 1;
    }
}
*/

/*
Better Approach

public class Solution {
    public bool IsPowerOfFour(int n) {
        if (n <= 0) return false;
        if (n == 1) return true;
        return n % 4 == 0 && IsPowerOfFour(n / 4);
    }
}
*/

public class Solution {
    public bool IsPowerOfFour(int n) {
        return n > 0 && (n & (n - 1)) == 0 && (n & 0x55555555) != 0;
    }
}
