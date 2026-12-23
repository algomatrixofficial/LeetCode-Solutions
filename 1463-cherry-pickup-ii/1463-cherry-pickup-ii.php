/*
Brute Force

class Solution {
    function cherryPickup($grid) {
        return $this->best($grid, 0, 0, count($grid[0]) - 1);
    }

    function best($g, $r, $c1, $c2) {
        $m = count($g);
        $n = count($g[0]);
        if ($c1 < 0 || $c1 >= $n || $c2 < 0 || $c2 >= $n) return PHP_INT_MIN;
        $here = $c1 == $c2 ? $g[$r][$c1] : $g[$r][$c1] + $g[$r][$c2];
        if ($r == $m - 1) return $here;
        $next = PHP_INT_MIN;
        for ($d1 = -1; $d1 <= 1; $d1++)
            for ($d2 = -1; $d2 <= 1; $d2++)
                $next = max($next, $this->best($g, $r + 1, $c1 + $d1, $c2 + $d2));
        return $here + $next;
    }
}
*/

/*
Better Approach

class Solution {
    function cherryPickup($grid) {
        $memo = [];
        return $this->best($grid, 0, 0, count($grid[0]) - 1, $memo);
    }

    function best($g, $r, $c1, $c2, &$memo) {
        $m = count($g);
        $n = count($g[0]);
        if ($c1 < 0 || $c1 >= $n || $c2 < 0 || $c2 >= $n) return PHP_INT_MIN;
        $key = ($r * $n + $c1) * $n + $c2;
        if (isset($memo[$key])) return $memo[$key];
        $res = $c1 == $c2 ? $g[$r][$c1] : $g[$r][$c1] + $g[$r][$c2];
        if ($r < $m - 1) {
            $next = PHP_INT_MIN;
            for ($d1 = -1; $d1 <= 1; $d1++)
                for ($d2 = -1; $d2 <= 1; $d2++)
                    $next = max($next, $this->best($g, $r + 1, $c1 + $d1, $c2 + $d2, $memo));
            $res += $next;
        }
        return $memo[$key] = $res;
    }
}
*/

class Solution {
    function cherryPickup($grid) {
        $m = count($grid);
        $n = count($grid[0]);
        $neg = PHP_INT_MIN;
        $dp = array_fill(0, $n, array_fill(0, $n, $neg));
        $dp[0][$n - 1] = $grid[0][0] + ($n > 1 ? $grid[0][$n - 1] : 0);
        for ($r = 1; $r < $m; $r++) {
            $nxt = array_fill(0, $n, array_fill(0, $n, $neg));
            for ($c1 = 0; $c1 < $n; $c1++) {
                for ($c2 = 0; $c2 < $n; $c2++) {
                    $prev = $neg;
                    for ($p1 = max(0, $c1 - 1); $p1 <= min($n - 1, $c1 + 1); $p1++)
                        for ($p2 = max(0, $c2 - 1); $p2 <= min($n - 1, $c2 + 1); $p2++)
                            $prev = max($prev, $dp[$p1][$p2]);
                    if ($prev == $neg) continue;
                    $nxt[$c1][$c2] = $prev + ($c1 == $c2 ? $grid[$r][$c1] : $grid[$r][$c1] + $grid[$r][$c2]);
                }
            }
            $dp = $nxt;
        }
        $ans = 0;
        foreach ($dp as $row) $ans = max($ans, max($row));
        return $ans;
    }
}
