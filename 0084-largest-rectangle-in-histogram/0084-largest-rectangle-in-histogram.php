/*
Brute Force

class Solution {
    function largestRectangleArea($heights) {
        $n = count($heights);
        $best = 0;
        for ($i = 0; $i < $n; $i++) {
            $h = PHP_INT_MAX;
            for ($j = $i; $j < $n; $j++) {
                $h = min($h, $heights[$j]);
                $best = max($best, $h * ($j - $i + 1));
            }
        }
        return $best;
    }
}
*/

/*
Better Approach

class Solution {
    function largestRectangleArea($heights) {
        $n = count($heights);
        $left = array_fill(0, $n, -1);
        $right = array_fill(0, $n, $n);
        $st = [];
        for ($i = 0; $i < $n; $i++) {
            while ($st && $heights[end($st)] >= $heights[$i]) array_pop($st);
            $left[$i] = $st ? end($st) : -1;
            $st[] = $i;
        }
        $st = [];
        for ($i = $n - 1; $i >= 0; $i--) {
            while ($st && $heights[end($st)] >= $heights[$i]) array_pop($st);
            $right[$i] = $st ? end($st) : $n;
            $st[] = $i;
        }
        $best = 0;
        for ($i = 0; $i < $n; $i++) $best = max($best, $heights[$i] * ($right[$i] - $left[$i] - 1));
        return $best;
    }
}
*/

class Solution {
    function largestRectangleArea($heights) {
        $n = count($heights);
        $st = [];
        $best = 0;
        for ($i = 0; $i <= $n; $i++) {
            $cur = $i == $n ? 0 : $heights[$i];
            while ($st && $heights[end($st)] >= $cur) {
                $h = $heights[array_pop($st)];
                $left = $st ? end($st) : -1;
                $best = max($best, $h * ($i - $left - 1));
            }
            $st[] = $i;
        }
        return $best;
    }
}
