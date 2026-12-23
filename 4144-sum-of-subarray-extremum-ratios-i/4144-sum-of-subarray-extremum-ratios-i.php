/*
Brute Force

class Solution {
    function extremumRatioSum($nums) {
        $n = count($nums);
        $total = 0.0;
        for ($i = 0; $i < $n; $i++)
            for ($j = $i; $j < $n; $j++) {
                $sub = array_slice($nums, $i, $j - $i + 1);
                $total += max($sub) / min($sub);
            }
        return $total;
    }
}
*/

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
