/*
Brute Force

class Solution {
    function jump($nums) {
        return $this->go($nums, 0);
    }
    function go($nums, $i) {
        if ($i >= count($nums) - 1) return 0;
        $best = PHP_INT_MAX;
        for ($s = 1; $s <= $nums[$i]; $s++) $best = min($best, 1 + $this->go($nums, $i + $s));
        return $best;
    }
}
*/

/*
Better Approach

class Solution {
    function jump($nums) {
        $n = count($nums);
        $dp = array_fill(0, $n, PHP_INT_MAX);
        $dp[$n - 1] = 0;
        for ($i = $n - 2; $i >= 0; $i--)
            for ($s = 1; $s <= $nums[$i] && $i + $s < $n; $s++)
                $dp[$i] = min($dp[$i], 1 + $dp[$i + $s]);
        return $dp[0];
    }
}
*/

class Solution {
    function jump($nums) {
        $jumps = 0;
        $end = 0;
        $far = 0;
        for ($i = 0; $i + 1 < count($nums); $i++) {
            $far = max($far, $i + $nums[$i]);
            if ($i == $end) {
                $jumps++;
                $end = $far;
            }
        }
        return $jumps;
    }
}
