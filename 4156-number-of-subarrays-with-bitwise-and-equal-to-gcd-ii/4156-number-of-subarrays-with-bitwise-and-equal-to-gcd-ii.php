/*
Brute Force

class Solution {
    function gcd($a, $b) {
        while ($b) {
            $t = $a % $b;
            $a = $b;
            $b = $t;
        }
        return $a;
    }

    function countSubarrays($nums, $queries) {
        $ans = [];
        foreach ($queries as [$l, $r]) {
            $count = 0;
            for ($i = $l; $i <= $r; $i++) {
                $a = $g = $nums[$i];
                for ($j = $i; $j <= $r; $j++) {
                    $a &= $nums[$j];
                    $g = $this->gcd($g, $nums[$j]);
                    if ($a == $g) $count++;
                }
            }
            $ans[] = $count;
        }
        return $ans;
    }
}
*/

class Solution {
    var $n;
    var $b1;
    var $b2;

    function gcd($a, $b) {
        while ($b) {
            $t = $a % $b;
            $a = $b;
            $b = $t;
        }
        return $a;
    }

    function add(&$b, $i, $v) {
        for ($i++; $i <= $this->n + 1; $i += $i & -$i) $b[$i] += $v;
    }

    function prefixSum($i) {
        if ($i < 0) return 0;
        $s1 = 0;
        $s2 = 0;
        for ($j = $i + 1; $j > 0; $j -= $j & -$j) {
            $s1 += $this->b1[$j];
            $s2 += $this->b2[$j];
        }
        return $s1 * ($i + 1) - $s2;
    }

    function countSubarrays($nums, $queries) {
        $n = count($nums);
        $this->n = $n;
        $this->b1 = array_fill(0, $n + 2, 0);
        $this->b2 = array_fill(0, $n + 2, 0);
        $byRight = array_fill(0, $n, []);
        foreach ($queries as $k => $q) $byRight[$q[1]][] = $k;
        $ans = array_fill(0, count($queries), 0);
        $groups = [];
        foreach ($nums as $j => $x) {
            $next = [];
            $m = 0;
            foreach ($groups as [$a, $g, $lo, $hi]) {
                $a &= $x;
                $g = $this->gcd($g, $x);
                if ($m > 0 && $next[$m - 1][0] == $a && $next[$m - 1][1] == $g) $next[$m - 1][3] = $hi;
                else $next[$m++] = [$a, $g, $lo, $hi];
            }
            if ($m > 0 && $next[$m - 1][0] == $x && $next[$m - 1][1] == $x) $next[$m - 1][3] = $j;
            else $next[$m++] = [$x, $x, $j, $j];
            $groups = $next;
            foreach ($groups as [$a, $g, $lo, $hi]) {
                if ($a == $g) {
                    $this->add($this->b1, $lo, 1);
                    $this->add($this->b1, $hi + 1, -1);
                    $this->add($this->b2, $lo, $lo);
                    $this->add($this->b2, $hi + 1, -($hi + 1));
                }
            }
            foreach ($byRight[$j] as $k) $ans[$k] = $this->prefixSum($j) - $this->prefixSum($queries[$k][0] - 1);
        }
        return $ans;
    }
}
