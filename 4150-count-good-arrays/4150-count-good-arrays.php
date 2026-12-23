/*
Brute Force

class Solution {
    function go($nums, $i, $prev) {
        if ($i == count($nums)) return 1;
        $total = 0;
        for ($v = 1; $v <= $nums[$i]; $v++)
            if ($i == 0 || abs($v - $prev) <= 1) $total = ($total + $this->go($nums, $i + 1, $v)) % 1000000007;
        return $total;
    }

    function countGoodArrays($nums) {
        return $this->go($nums, 0, 0);
    }
}
*/

class Solution {
    function countGoodArrays($nums) {
        $MOD = 1000000007;
        $dp = array_fill(0, 102, 0);
        for ($v = 1; $v <= $nums[0]; $v++) $dp[$v] = 1;
        for ($i = 1; $i < count($nums); $i++) {
            $nd = array_fill(0, 102, 0);
            for ($v = 1; $v <= $nums[$i]; $v++) $nd[$v] = ($dp[$v - 1] + $dp[$v] + $dp[$v + 1]) % $MOD;
            $dp = $nd;
        }
        return array_sum($dp) % $MOD;
    }
}
