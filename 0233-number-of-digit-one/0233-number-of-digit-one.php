/*
Brute Force

class Solution {
    function countDigitOne($n) {
        $count = 0;
        for ($i = 1; $i <= $n; $i++) $count += substr_count((string)$i, '1');
        return $count;
    }
}
*/

/*
Better Approach

class Solution {
    function countDigitOne($n) {
        if ($n <= 0) return 0;
        if ($n < 10) return 1;
        $p = 1;
        while ($p * 10 <= $n) $p *= 10;
        $first = intdiv($n, $p);
        $rest = $n % $p;
        $lead = $first == 1 ? $rest + 1 : $p;
        return $lead + $first * $this->countDigitOne($p - 1) + $this->countDigitOne($rest);
    }
}
*/

class Solution {
    function countDigitOne($n) {
        $count = 0;
        for ($m = 1; $m <= $n; $m *= 10) {
            $a = intdiv($n, $m);
            $b = $n % $m;
            $count += intdiv($a + 8, 10) * $m + ($a % 10 == 1 ? $b + 1 : 0);
        }
        return $count;
    }
}
