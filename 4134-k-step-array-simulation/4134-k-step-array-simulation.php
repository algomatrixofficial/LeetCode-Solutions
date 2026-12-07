/*
Brute Force

class Solution {
    function simulateArray($nums, $k) {
        $a = $nums;
        $n = count($a);
        for ($step = 0; $step < $k; $step++) {
            $updated = $a;
            for ($i = 0; $i < $n; $i++) {
                if ($i > 0 && $a[$i] > $a[$i - 1]) $updated[$i]++;
                if ($i < $n - 1 && $a[$i] <= $a[$i + 1]) $updated[$i]--;
            }
            $a = $updated;
        }
        return $a;
    }
}
*/

/*
Better Approach

class Solution {
    function simulateArray($nums, $k) {
        $n = count($nums);
        $cur = $nums;
        $nxt = array_fill(0, $n, 0);
        while ($k-- > 0) {
            for ($i = 0; $i < $n; $i++) {
                $d = 0;
                if ($i > 0 && $cur[$i] > $cur[$i - 1]) $d++;
                if ($i < $n - 1 && $cur[$i] <= $cur[$i + 1]) $d--;
                $nxt[$i] = $cur[$i] + $d;
            }
            [$cur, $nxt] = [$nxt, $cur];
        }
        return $cur;
    }
}
*/

class Solution {
    function simulateArray($nums, $k) {
        $n = count($nums);
        while ($k-- > 0) {
            $prev = $nums[0];
            for ($i = 0; $i < $n; $i++) {
                $cur = $nums[$i];
                $d = 0;
                if ($i > 0 && $cur > $prev) $d++;
                if ($i < $n - 1 && $cur <= $nums[$i + 1]) $d--;
                $prev = $cur;
                $nums[$i] = $cur + $d;
            }
        }
        return $nums;
    }
}
