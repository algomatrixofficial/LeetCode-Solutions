/*
Brute Force

class Solution {
    function longestMirrorSubsequence($nums) {
        $n = count($nums);
        $best = 0;
        for ($mask = 1; $mask < (1 << $n); $mask++) {
            $seq = [];
            for ($i = 0; $i < $n; $i++) if ($mask >> $i & 1) $seq[] = $nums[$i];
            $m = count($seq);
            $half = intdiv($m, 2);
            $left = 0;
            $right = 0;
            for ($i = 0; $i < $half; $i++) {
                $left += $seq[$i];
                $right += $seq[$m - 1 - $i];
            }
            if ($left == $right) $best = max($best, $m);
        }
        return $best;
    }
}
*/

/*
Better Approach

class Solution {
    function reach($nums, $from, $to) {
        $dp = array_fill(0, 26, array_fill(0, 1001, false));
        $dp[0][500] = true;
        for ($i = $from; $i < $to; $i++) {
            $x = $nums[$i];
            for ($k = 25; $k >= 1; $k--)
                for ($s = 0; $s <= 1000; $s++)
                    if ($dp[$k - 1][$s] && $s + $x >= 0 && $s + $x <= 1000) $dp[$k][$s + $x] = true;
        }
        return $dp;
    }

    function longestMirrorSubsequence($nums) {
        $n = count($nums);
        $best = 1;
        for ($b = 0; $b <= $n; $b++) {
            $left = $this->reach($nums, 0, $b);
            $right = $this->reach($nums, $b, $n);
            for ($k = 1; $k < 26; $k++)
                for ($s = 0; $s <= 1000; $s++)
                    if ($left[$k][$s] && $right[$k][$s]) $best = max($best, 2 * $k);
        }
        for ($p = 0; $p < $n; $p++) {
            $left = $this->reach($nums, 0, $p);
            $right = $this->reach($nums, $p + 1, $n);
            for ($k = 1; $k < 26; $k++)
                for ($s = 0; $s <= 1000; $s++)
                    if ($left[$k][$s] && $right[$k][$s]) $best = max($best, 2 * $k + 1);
        }
        return $best;
    }
}
*/

class Solution {
    function longestMirrorSubsequence($nums) {
        $n = count($nums);
        $empty = array_fill(0, 26, []);
        $pre = array_fill(0, $n + 1, $empty);
        $suf = array_fill(0, $n + 1, $empty);
        $pre[0][0][500] = true;
        $suf[$n][0][500] = true;
        for ($i = 0; $i < $n; $i++) {
            $x = $nums[$i];
            $pre[$i + 1] = $pre[$i];
            for ($k = 1; $k < 26; $k++)
                foreach ($pre[$i][$k - 1] as $s => $_) $pre[$i + 1][$k][$s + $x] = true;
        }
        for ($i = $n - 1; $i >= 0; $i--) {
            $x = $nums[$i];
            $suf[$i] = $suf[$i + 1];
            for ($k = 1; $k < 26; $k++)
                foreach ($suf[$i + 1][$k - 1] as $s => $_) $suf[$i][$k][$s + $x] = true;
        }
        $best = 1;
        for ($b = 0; $b <= $n; $b++)
            for ($k = 1; $k < 26; $k++)
                if (array_intersect_key($pre[$b][$k], $suf[$b][$k])) $best = max($best, 2 * $k);
        for ($p = 0; $p < $n; $p++)
            for ($k = 1; $k < 26; $k++)
                if (array_intersect_key($pre[$p][$k], $suf[$p + 1][$k])) $best = max($best, 2 * $k + 1);
        return $best;
    }
}
