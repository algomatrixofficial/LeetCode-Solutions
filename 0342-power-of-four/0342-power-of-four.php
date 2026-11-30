/*
Brute Force

class Solution {
    function isPowerOfFour($n) {
        if ($n <= 0) return false;
        while ($n % 4 == 0) $n = intdiv($n, 4);
        return $n == 1;
    }
}
*/

/*
Better Approach

class Solution {
    function isPowerOfFour($n) {
        if ($n <= 0) return false;
        if ($n == 1) return true;
        return $n % 4 == 0 && $this->isPowerOfFour(intdiv($n, 4));
    }
}
*/

class Solution {
    function isPowerOfFour($n) {
        return $n > 0 && ($n & ($n - 1)) == 0 && ($n & 0x55555555) != 0;
    }
}
