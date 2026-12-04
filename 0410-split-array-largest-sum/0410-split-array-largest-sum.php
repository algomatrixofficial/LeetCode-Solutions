/*
Brute Force

class Solution {
    function splitArray($nums, $k) {
        return $this->solve($nums, 0, $k);
    }

    function solve($nums, $i, $k) {
        $n = count($nums);
        if ($k == 1) return array_sum(array_slice($nums, $i));
        $best = PHP_INT_MAX;
        $sum = 0;
        for ($j = $i; $j <= $n - $k; $j++) {
            $sum += $nums[$j];
            $best = min($best, max($sum, $this->solve($nums, $j + 1, $k - 1)));
        }
        return $best;
    }
}
*/

/*
Better Approach

class Solution {
    function splitArray($nums, $k) {
        $n = count($nums);
        $pre = [0];
        foreach ($nums as $x) $pre[] = end($pre) + $x;
        $dp = array_fill(0, $k + 1, array_fill(0, $n + 1, PHP_INT_MAX));
        $dp[0][0] = 0;
        for ($p = 1; $p <= $k; $p++)
            for ($i = 1; $i <= $n; $i++)
                for ($j = $p - 1; $j < $i; $j++)
                    if ($dp[$p - 1][$j] != PHP_INT_MAX) $dp[$p][$i] = min($dp[$p][$i], max($dp[$p - 1][$j], $pre[$i] - $pre[$j]));
        return $dp[$k][$n];
    }
}
*/

class Solution {
    function splitArray($nums, $k) {
        $lo = max($nums);
        $hi = array_sum($nums);
        while ($lo < $hi) {
            $mid = intdiv($lo + $hi, 2);
            $parts = 1;
            $sum = 0;
            foreach ($nums as $x) {
                if ($sum + $x > $mid) {
                    $parts++;
                    $sum = 0;
                }
                $sum += $x;
            }
            if ($parts <= $k) $hi = $mid;
            else $lo = $mid + 1;
        }
        return $lo;
    }
}
