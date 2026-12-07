/*
Brute Force

class Solution {
    function bfs($grid, $sr, $sc, $tr, $tc) {
        $m = count($grid);
        $n = count($grid[0]);
        $dr = [-1, 0, 1, 0];
        $dc = [0, 1, 0, -1];
        $dist = array_fill(0, $m * $n, -1);
        $dist[$sr * $n + $sc] = 1;
        $q = [$sr * $n + $sc];
        for ($h = 0; $h < count($q); $h++) {
            $cur = $q[$h];
            $r = intdiv($cur, $n);
            $c = $cur % $n;
            if ($r == $tr && $c == $tc) return $dist[$cur];
            for ($d = 0; $d < 4; $d++) {
                if (!($grid[$r][$c] >> $d & 1)) continue;
                $nr = $r + $dr[$d];
                $nc = $c + $dc[$d];
                if ($nr < 0 || $nr >= $m || $nc < 0 || $nc >= $n || $dist[$nr * $n + $nc] != -1) continue;
                $dist[$nr * $n + $nc] = $dist[$cur] + 1;
                $q[] = $nr * $n + $nc;
            }
        }
        return -1;
    }

    function minStepsToTarget($grid, $target) {
        $m = count($grid);
        $n = count($grid[0]);
        $best = -1;
        for ($r = 0; $r < $m; $r++)
            for ($c = 0; $c < $n; $c++) {
                $g = $grid[$r][$c];
                if (($r == 0 && ($g & 1)) || ($c == $n - 1 && ($g & 2)) || ($r == $m - 1 && ($g & 4)) || ($c == 0 && ($g & 8))) {
                    $d = $this->bfs($grid, $r, $c, $target[0], $target[1]);
                    if ($d != -1 && ($best == -1 || $d < $best)) $best = $d;
                }
            }
        return $best;
    }
}
*/

/*
Better Approach

class Solution {
    function minStepsToTarget($grid, $target) {
        $m = count($grid);
        $n = count($grid[0]);
        $dr = [-1, 0, 1, 0];
        $dc = [0, 1, 0, -1];
        $dist = array_fill(0, $m * $n, -1);
        $start = $target[0] * $n + $target[1];
        $dist[$start] = 0;
        $q = [$start];
        for ($h = 0; $h < count($q); $h++) {
            $cur = $q[$h];
            $r = intdiv($cur, $n);
            $c = $cur % $n;
            for ($d = 0; $d < 4; $d++) {
                if (!($grid[$r][$c] >> $d & 1)) continue;
                $nr = $r + $dr[$d];
                $nc = $c + $dc[$d];
                if ($nr < 0 || $nr >= $m || $nc < 0 || $nc >= $n || $dist[$nr * $n + $nc] != -1) continue;
                $dist[$nr * $n + $nc] = $dist[$cur] + 1;
                $q[] = $nr * $n + $nc;
            }
        }
        $best = -1;
        for ($r = 0; $r < $m; $r++)
            for ($c = 0; $c < $n; $c++) {
                $g = $grid[$r][$c];
                $d = $dist[$r * $n + $c];
                $entrance = ($r == 0 && ($g & 1)) || ($c == $n - 1 && ($g & 2)) || ($r == $m - 1 && ($g & 4)) || ($c == 0 && ($g & 8));
                if ($entrance && $d != -1 && ($best == -1 || $d + 1 < $best)) $best = $d + 1;
            }
        return $best;
    }
}
*/

class Solution {
    function minStepsToTarget($grid, $target) {
        $m = count($grid);
        $n = count($grid[0]);
        $dr = [-1, 0, 1, 0];
        $dc = [0, 1, 0, -1];
        $dist = array_fill(0, $m * $n, -1);
        $q = [];
        for ($r = 0; $r < $m; $r++)
            for ($c = 0; $c < $n; $c++) {
                $g = $grid[$r][$c];
                if (($r == 0 && ($g & 1)) || ($c == $n - 1 && ($g & 2)) || ($r == $m - 1 && ($g & 4)) || ($c == 0 && ($g & 8))) {
                    $dist[$r * $n + $c] = 1;
                    $q[] = $r * $n + $c;
                }
            }
        $goal = $target[0] * $n + $target[1];
        for ($h = 0; $h < count($q); $h++) {
            $cur = $q[$h];
            if ($cur == $goal) return $dist[$cur];
            $r = intdiv($cur, $n);
            $c = $cur % $n;
            $g = $grid[$r][$c];
            for ($d = 0; $d < 4; $d++) {
                if (!($g >> $d & 1)) continue;
                $nr = $r + $dr[$d];
                $nc = $c + $dc[$d];
                if ($nr < 0 || $nr >= $m || $nc < 0 || $nc >= $n || $dist[$nr * $n + $nc] != -1) continue;
                $dist[$nr * $n + $nc] = $dist[$cur] + 1;
                $q[] = $nr * $n + $nc;
            }
        }
        return -1;
    }
}
