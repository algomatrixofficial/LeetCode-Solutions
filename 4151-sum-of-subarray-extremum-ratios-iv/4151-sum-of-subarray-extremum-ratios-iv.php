/*
Brute Force

class Solution {
    function extremumRatioSum($nums) {
        $n = count($nums);
        $total = 0;
        for ($i = 0; $i < $n; $i++) {
            $mx = $mn = $nums[$i];
            for ($j = $i; $j < $n; $j++) {
                if ($nums[$j] > $mx) $mx = $nums[$j];
                if ($nums[$j] < $mn) $mn = $nums[$j];
                $total += intdiv($mx, $mn);
            }
        }
        return $total;
    }
}
*/

class Solution {
    function extremumRatioSum($a) {
        $n = count($a);
        $sp = [$a];
        for ($j = 1; (1 << $j) <= $n; $j++) {
            $prev = $sp[$j - 1];
            $h = 1 << ($j - 1);
            $cur = [];
            $len = $n - (1 << $j) + 1;
            for ($i = 0; $i < $len; $i++) $cur[] = $prev[$i] > $prev[$i + $h] ? $prev[$i] : $prev[$i + $h];
            $sp[] = $cur;
        }
        $lg = array_fill(0, $n + 1, 0);
        for ($i = 2; $i <= $n; $i++) $lg[$i] = $lg[$i >> 1] + 1;
        $pl = array_fill(0, $n, -1);
        $nr = array_fill(0, $n, $n);
        $st = [];
        for ($i = 0; $i < $n; $i++) {
            while ($st && $a[end($st)] > $a[$i]) $nr[array_pop($st)] = $i;
            $pl[$i] = $st ? end($st) : -1;
            $st[] = $i;
        }
        $total = 0;
        for ($i = 0; $i < $n; $i++) {
            $v = $a[$i];
            $L = $pl[$i];
            $R = $nr[$i];
            $tot = ($i - $L) * ($R - $i);
            $total += $tot;
            $lmax = 0;
            $rmx = 0;
            if ($i - 1 > $L) {
                $k = $lg[$i - 1 - $L];
                $lmax = max($sp[$k][$L + 1], $sp[$k][$i - (1 << $k)]);
            }
            if ($R - 1 > $i) {
                $k = $lg[$R - 1 - $i];
                $rmx = max($sp[$k][$i + 1], $sp[$k][$R - (1 << $k)]);
            }
            $top = max($lmax, $rmx);
            $p = $i - 1;
            $q = $i + 1;
            for ($x = 2 * $v; $x <= $top; $x += $v) {
                $lp = $L;
                $rq = $R;
                if ($x <= $lmax) {
                    $b = 0;
                    while ($p - (1 << $b) + 1 > $L && $sp[$b][$p - (1 << $b) + 1] < $x) {
                        $p -= 1 << $b;
                        $b++;
                    }
                    while ($b > 0) {
                        $b--;
                        $s = $p - (1 << $b) + 1;
                        if ($s > $L && $sp[$b][$s] < $x) $p = $s - 1;
                    }
                    $lp = $p;
                }
                if ($x <= $rmx) {
                    $b = 0;
                    while ($q + (1 << $b) - 1 < $R && $sp[$b][$q] < $x) {
                        $q += 1 << $b;
                        $b++;
                    }
                    while ($b > 0) {
                        $b--;
                        if ($q + (1 << $b) - 1 < $R && $sp[$b][$q] < $x) $q += 1 << $b;
                    }
                    $rq = $q;
                }
                $total += $tot - ($i - $lp) * ($rq - $i);
            }
        }
        return $total;
    }
}
