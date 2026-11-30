/*
Brute Force

class Solution {
    function isPowerOfThree($n) {
        if ($n <= 0) return false;
        while ($n % 3 == 0) $n = intdiv($n, 3);
        return $n == 1;
    }
}
*/

/*
Better Approach

class Solution {
    function isPowerOfThree($n) {
        if ($n <= 0) return false;
        if ($n == 1) return true;
        return $n % 3 == 0 && $this->isPowerOfThree(intdiv($n, 3));
    }
}
*/

class Solution {
    function isPowerOfThree($n) {
        return $n > 0 && 1162261467 % $n == 0;
    }
}
