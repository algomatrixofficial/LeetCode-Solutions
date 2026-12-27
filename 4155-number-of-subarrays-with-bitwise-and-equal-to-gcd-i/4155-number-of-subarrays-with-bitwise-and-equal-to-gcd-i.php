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

    function countSubarrays($nums) {
        $n = count($nums);
        $count = 0;
        for ($i = 0; $i < $n; $i++) {
            $a = $g = $nums[$i];
            for ($j = $i; $j < $n; $j++) {
                $a &= $nums[$j];
                $g = $this->gcd($g, $nums[$j]);
                if ($a == $g) $count++;
            }
        }
        return $count;
    }
}
*/

class Solution {
    function gcd($a, $b) {
        while ($b) {
            $t = $a % $b;
            $a = $b;
            $b = $t;
        }
        return $a;
    }

    function countSubarrays($nums) {
        $groups = [];
        $count = 0;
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
            foreach ($groups as [$a, $g, $lo, $hi]) if ($a == $g) $count += $hi - $lo + 1;
        }
        return $count;
    }
}
