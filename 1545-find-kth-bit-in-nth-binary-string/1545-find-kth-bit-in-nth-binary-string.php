/*
Brute Force

class Solution {
    function findKthBit($n, $k) {
        $s = "0";
        for ($i = 2; $i <= $n; $i++) {
            $inv = strtr(strrev($s), "01", "10");
            $s = $s . "1" . $inv;
        }
        return $s[$k - 1];
    }
}
*/

/*
Better Approach

class Solution {
    function findKthBit($n, $k) {
        if ($n == 1) return "0";
        $mid = 1 << ($n - 1);
        if ($k == $mid) return "1";
        if ($k < $mid) return $this->findKthBit($n - 1, $k);
        return $this->findKthBit($n - 1, 2 * $mid - $k) == "0" ? "1" : "0";
    }
}
*/

class Solution {
    function findKthBit($n, $k) {
        if ($k & 1) return (string)(($k >> 1) & 1);
        $odd = intdiv($k, $k & -$k);
        return (string)(1 - (($odd >> 1) & 1));
    }
}
