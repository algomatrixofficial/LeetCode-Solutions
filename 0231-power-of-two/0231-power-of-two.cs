/*
Brute Force

public class Solution {
    public bool IsPowerOfTwo(int n) {
        if (n <= 0) return false;
        while (n % 2 == 0) n /= 2;
        return n == 1;
    }
}
*/

/*
Better Approach

public class Solution {
    public bool IsPowerOfTwo(int n) {
        if (n <= 0) return false;
        if (n == 1) return true;
        return n % 2 == 0 && IsPowerOfTwo(n / 2);
    }
}
*/

public class Solution {
    public bool IsPowerOfTwo(int n) {
        return n > 0 && (n & (n - 1)) == 0;
    }
}
