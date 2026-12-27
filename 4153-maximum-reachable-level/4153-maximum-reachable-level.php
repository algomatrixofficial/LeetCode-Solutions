/*
Brute Force

class Solution {
    function maxLevel($x, $fastRate, $slowRate, $t) {
        $level = $x;
        while ($level < 100) {
            $cost = $level < 70 ? $fastRate : $slowRate;
            if ($t < $cost) break;
            $t -= $cost;
            $level++;
        }
        return $level;
    }
}
*/

class Solution {
    function maxLevel($x, $fastRate, $slowRate, $t) {
        $level = $x;
        if ($level < 70) {
            $k = min(70 - $level, intdiv($t, $fastRate));
            $level += $k;
            $t -= $k * $fastRate;
        }
        if ($level >= 70) $level += min(100 - $level, intdiv($t, $slowRate));
        return $level;
    }
}
