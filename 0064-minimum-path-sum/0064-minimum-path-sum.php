/*
Brute Force

class Solution {
    function minPathSum($grid) {
        return $this->best($grid, 0, 0);
    }

    function best($g, $i, $j) {
        $m = count($g);
        $n = count($g[0]);
        if ($i == $m - 1 && $j == $n - 1) return $g[$i][$j];
        if ($i == $m - 1) return $g[$i][$j] + $this->best($g, $i, $j + 1);
        if ($j == $n - 1) return $g[$i][$j] + $this->best($g, $i + 1, $j);
        return $g[$i][$j] + min($this->best($g, $i + 1, $j), $this->best($g, $i, $j + 1));
    }
}
*/

/*
Better Approach

class Solution {
    function minPathSum($grid) {
        $memo = [];
        return $this->best($grid, 0, 0, $memo);
    }

    function best($g, $i, $j, &$memo) {
        $m = count($g);
        $n = count($g[0]);
        if ($i == $m - 1 && $j == $n - 1) return $g[$i][$j];
        $key = $i * $n + $j;
        if (isset($memo[$key])) return $memo[$key];
        if ($i == $m - 1) $res = $g[$i][$j] + $this->best($g, $i, $j + 1, $memo);
        elseif ($j == $n - 1) $res = $g[$i][$j] + $this->best($g, $i + 1, $j, $memo);
        else $res = $g[$i][$j] + min($this->best($g, $i + 1, $j, $memo), $this->best($g, $i, $j + 1, $memo));
        return $memo[$key] = $res;
    }
}
*/

class Solution {
    function minPathSum($grid) {
        $n = count($grid[0]);
        $dp = array_fill(0, $n, PHP_INT_MAX);
        $dp[0] = 0;
        foreach ($grid as $row) {
            for ($j = 0; $j < $n; $j++) {
                $fromLeft = $j > 0 ? $dp[$j - 1] : PHP_INT_MAX;
                $dp[$j] = $row[$j] + min($dp[$j], $fromLeft);
            }
        }
        return $dp[$n - 1];
    }
}
