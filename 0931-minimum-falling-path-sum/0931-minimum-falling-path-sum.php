/*
Brute Force

class Solution {
    function minFallingPathSum($matrix) {
        $n = count($matrix);
        $ans = PHP_INT_MAX;
        for ($j = 0; $j < $n; $j++) $ans = min($ans, $this->fall($matrix, 0, $j));
        return $ans;
    }

    function fall($a, $i, $j) {
        $n = count($a);
        if ($j < 0 || $j >= $n) return PHP_INT_MAX;
        if ($i == $n - 1) return $a[$i][$j];
        return $a[$i][$j] + min($this->fall($a, $i + 1, $j - 1), $this->fall($a, $i + 1, $j), $this->fall($a, $i + 1, $j + 1));
    }
}
*/

/*
Better Approach

class Solution {
    function minFallingPathSum($matrix) {
        $n = count($matrix);
        $memo = [];
        $ans = PHP_INT_MAX;
        for ($j = 0; $j < $n; $j++) $ans = min($ans, $this->fall($matrix, 0, $j, $memo));
        return $ans;
    }

    function fall($a, $i, $j, &$memo) {
        $n = count($a);
        if ($j < 0 || $j >= $n) return PHP_INT_MAX;
        if ($i == $n - 1) return $a[$i][$j];
        $key = $i * $n + $j;
        if (!isset($memo[$key])) {
            $memo[$key] = $a[$i][$j] + min($this->fall($a, $i + 1, $j - 1, $memo), $this->fall($a, $i + 1, $j, $memo), $this->fall($a, $i + 1, $j + 1, $memo));
        }
        return $memo[$key];
    }
}
*/

class Solution {
    function minFallingPathSum($matrix) {
        $n = count($matrix);
        $dp = $matrix[0];
        for ($i = 1; $i < $n; $i++) {
            $cur = [];
            for ($j = 0; $j < $n; $j++) {
                $best = $dp[$j];
                if ($j > 0) $best = min($best, $dp[$j - 1]);
                if ($j < $n - 1) $best = min($best, $dp[$j + 1]);
                $cur[$j] = $matrix[$i][$j] + $best;
            }
            $dp = $cur;
        }
        return min($dp);
    }
}
