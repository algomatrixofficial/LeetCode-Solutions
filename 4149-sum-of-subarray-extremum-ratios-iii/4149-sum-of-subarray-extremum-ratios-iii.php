/*
Brute Force

class Solution {
    function extremumRatioSum($nums) {
        $n = count($nums);
        $total = 0;
        for ($i = 0; $i < $n; $i++) {
            $mx = $mn = $nums[$i];
            for ($j = $i; $j < $n; $j++) {
                $mx = max($mx, $nums[$j]);
                $mn = min($mn, $nums[$j]);
                $total += intdiv($mn, $mx);
            }
        }
        return $total;
    }
}
*/

class Solution {
    function extremumRatioSum($nums) {
        $total = 0;
        $run = 0;
        foreach ($nums as $i => $x) {
            $run = ($i > 0 && $x == $nums[$i - 1]) ? $run + 1 : 1;
            $total += $run;
        }
        return $total;
    }
}
