/*
Brute Force

class Solution {
    function isPowerOfTwo($n) {
        if ($n <= 0) return false;
        while ($n % 2 == 0) $n = intdiv($n, 2);
        return $n == 1;
    }
}
*/

/*
Better Approach

class Solution {
    function isPowerOfTwo($n) {
        if ($n <= 0) return false;
        if ($n == 1) return true;
        return $n % 2 == 0 && $this->isPowerOfTwo(intdiv($n, 2));
    }
}
*/

class Solution {
    function isPowerOfTwo($n) {
        return $n > 0 && ($n & ($n - 1)) == 0;
    }
}
