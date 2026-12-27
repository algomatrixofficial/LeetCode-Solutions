/*
Brute Force

class Solution {
    function findPermutationDifference($s, $t) {
        $n = strlen($s);
        $used = array_fill(0, $n, false);
        $total = 0;
        for ($i = 0; $i < $n; $i++) {
            for ($j = 0; $j < $n; $j++) {
                if (!$used[$j] && $t[$j] === $s[$i]) {
                    $used[$j] = true;
                    $total += abs($i - $j);
                    break;
                }
            }
        }
        return $total;
    }
}
*/

class Solution {
    function findPermutationDifference($s, $t) {
        $n = strlen($s);
        $pos = [];
        for ($j = 0; $j < $n; $j++) $pos[$t[$j]][] = $j;
        $ptr = [];
        foreach ($pos as $c => $v) $ptr[$c] = 0;
        $total = 0;
        for ($i = 0; $i < $n; $i++) {
            $c = $s[$i];
            $total += abs($i - $pos[$c][$ptr[$c]++]);
        }
        return $total;
    }
}
