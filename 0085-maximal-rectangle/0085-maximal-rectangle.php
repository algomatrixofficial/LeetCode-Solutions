/*
Brute Force

class Solution {
    function maximalRectangle($matrix) {
        $m = count($matrix);
        $n = count($matrix[0]);
        $best = 0;
        for ($r1 = 0; $r1 < $m; $r1++)
            for ($c1 = 0; $c1 < $n; $c1++)
                for ($r2 = $r1; $r2 < $m; $r2++)
                    for ($c2 = $c1; $c2 < $n; $c2++) {
                        $ok = true;
                        for ($r = $r1; $r <= $r2 && $ok; $r++)
                            for ($c = $c1; $c <= $c2 && $ok; $c++)
                                if ($matrix[$r][$c] == "0") $ok = false;
                        if ($ok) $best = max($best, ($r2 - $r1 + 1) * ($c2 - $c1 + 1));
                    }
        return $best;
    }
}
*/

/*
Better Approach

class Solution {
    function maximalRectangle($matrix) {
        $m = count($matrix);
        $n = count($matrix[0]);
        $width = array_fill(0, $m, array_fill(0, $n, 0));
        for ($r = 0; $r < $m; $r++)
            for ($c = 0; $c < $n; $c++)
                if ($matrix[$r][$c] == "1") $width[$r][$c] = ($c > 0 ? $width[$r][$c - 1] : 0) + 1;
        $best = 0;
        for ($r = 0; $r < $m; $r++)
            for ($c = 0; $c < $n; $c++) {
                $w = PHP_INT_MAX;
                for ($k = $r; $k >= 0 && $width[$k][$c] > 0; $k--) {
                    $w = min($w, $width[$k][$c]);
                    $best = max($best, $w * ($r - $k + 1));
                }
            }
        return $best;
    }
}
*/

class Solution {
    function maximalRectangle($matrix) {
        $n = count($matrix[0]);
        $h = array_fill(0, $n + 1, 0);
        $best = 0;
        foreach ($matrix as $row) {
            for ($c = 0; $c < $n; $c++) $h[$c] = $row[$c] == "1" ? $h[$c] + 1 : 0;
            $st = [];
            for ($i = 0; $i <= $n; $i++) {
                while ($st && $h[end($st)] >= $h[$i]) {
                    $height = $h[array_pop($st)];
                    $left = $st ? end($st) : -1;
                    $best = max($best, $height * ($i - $left - 1));
                }
                $st[] = $i;
            }
        }
        return $best;
    }
}
