/*
Brute Force

class Solution {
    function maximalSquare($matrix) {
        $m = count($matrix);
        $n = count($matrix[0]);
        $best = 0;
        for ($i = 0; $i < $m; $i++) {
            for ($j = 0; $j < $n; $j++) {
                $k = 0;
                while ($i + $k < $m && $j + $k < $n && $this->allOnes($matrix, $i, $j, $k)) $k++;
                $best = max($best, $k);
            }
        }
        return $best * $best;
    }

    function allOnes($a, $i, $j, $k) {
        for ($t = 0; $t <= $k; $t++) {
            if ($a[$i + $k][$j + $t] != '1' || $a[$i + $t][$j + $k] != '1') return false;
        }
        return true;
    }
}
*/

/*
Better Approach

class Solution {
    function maximalSquare($matrix) {
        $m = count($matrix);
        $n = count($matrix[0]);
        $dp = array_fill(0, $m + 1, array_fill(0, $n + 1, 0));
        $best = 0;
        for ($i = 1; $i <= $m; $i++) {
            for ($j = 1; $j <= $n; $j++) {
                if ($matrix[$i - 1][$j - 1] == '1') {
                    $dp[$i][$j] = 1 + min($dp[$i - 1][$j], $dp[$i][$j - 1], $dp[$i - 1][$j - 1]);
                    $best = max($best, $dp[$i][$j]);
                }
            }
        }
        return $best * $best;
    }
}
*/

class Solution {
    function maximalSquare($matrix) {
        $n = count($matrix[0]);
        $dp = array_fill(0, $n + 1, 0);
        $best = 0;
        foreach ($matrix as $row) {
            $diag = 0;
            for ($j = 1; $j <= $n; $j++) {
                $up = $dp[$j];
                $dp[$j] = $row[$j - 1] == '1' ? 1 + min($up, $dp[$j - 1], $diag) : 0;
                $best = max($best, $dp[$j]);
                $diag = $up;
            }
        }
        return $best * $best;
    }
}
