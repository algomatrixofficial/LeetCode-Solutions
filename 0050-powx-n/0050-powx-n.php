/*
Brute Force

class Solution {
    function myPow($x, $n) {
        if ($n < 0) {
            $x = 1 / $x;
            $n = -$n;
        }
        $ans = 1.0;
        for ($i = 0; $i < $n; $i++) $ans *= $x;
        return $ans;
    }
}
*/

/*
Better Approach

class Solution {
    function myPow($x, $n) {
        if ($n < 0) return 1 / $this->myPow($x, -$n);
        if ($n == 0) return 1.0;
        $half = $this->myPow($x, intdiv($n, 2));
        return $n % 2 == 1 ? $half * $half * $x : $half * $half;
    }
}
*/

class Solution {
    function myPow($x, $n) {
        $neg = $n < 0;
        $e = $neg ? -$n : $n;
        $ans = 1.0;
        $base = (float)$x;
        while ($e > 0) {
            if ($e % 2 == 1) $ans *= $base;
            $base *= $base;
            $e = intdiv($e, 2);
        }
        return $neg ? 1.0 / $ans : $ans;
    }
}
