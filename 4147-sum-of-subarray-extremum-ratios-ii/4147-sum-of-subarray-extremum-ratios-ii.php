/*
Brute Force

class Solution {
    function extremumRatioSum($nums) {
        $n = count($nums);
        $total = 0.0;
        for ($i = 0; $i < $n; $i++) {
            $mx = $mn = $nums[$i];
            for ($j = $i; $j < $n; $j++) {
                if ($nums[$j] > $mx) $mx = $nums[$j];
                if ($nums[$j] < $mn) $mn = $nums[$j];
                $total += $mx / $mn;
            }
        }
        return $total;
    }
}
*/

class Solution {
    var $a;

    function solve($lo, $hi) {
        if ($lo == $hi) return 1.0;
        $mid = intdiv($lo + $hi, 2);
        $res = $this->solve($lo, $mid) + $this->solve($mid + 1, $hi);
        $m = $hi - $mid;
        $rmx = [];
        $rmn = [];
        $pmx = [0.0];
        $pinv = [0.0];
        $prat = [0.0];
        $cx = 0;
        $cn = PHP_INT_MAX;
        for ($t = 0; $t < $m; $t++) {
            $v = $this->a[$mid + 1 + $t];
            if ($v > $cx) $cx = $v;
            if ($v < $cn) $cn = $v;
            $rmx[$t] = $cx;
            $rmn[$t] = $cn;
            $pmx[$t + 1] = $pmx[$t] + $cx;
            $pinv[$t + 1] = $pinv[$t] + 1.0 / $cn;
            $prat[$t + 1] = $prat[$t] + $cx / $cn;
        }
        $p1 = $p2 = 0;
        $lx = 0;
        $ln = PHP_INT_MAX;
        for ($i = $mid; $i >= $lo; $i--) {
            $v = $this->a[$i];
            if ($v > $lx) $lx = $v;
            if ($v < $ln) $ln = $v;
            while ($p1 < $m && $rmx[$p1] <= $lx) $p1++;
            while ($p2 < $m && $rmn[$p2] >= $ln) $p2++;
            $x = min($p1, $p2);
            $y = max($p1, $p2);
            $res += $x * $lx / $ln;
            $res += $p1 < $p2 ? ($pmx[$y] - $pmx[$x]) / $ln : $lx * ($pinv[$y] - $pinv[$x]);
            $res += $prat[$m] - $prat[$y];
        }
        return $res;
    }

    function extremumRatioSum($nums) {
        $this->a = $nums;
        return (float)$this->solve(0, count($nums) - 1);
    }
}
