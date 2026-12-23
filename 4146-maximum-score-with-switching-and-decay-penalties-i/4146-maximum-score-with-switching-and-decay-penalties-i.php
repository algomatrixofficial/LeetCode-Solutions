/*
Brute Force

class Solution {
    function go($ev, $tc, $dc, $i, $s, $run) {
        if ($i == count($ev)) return 0;
        $best = PHP_INT_MIN;
        for ($c = 0; $c < 3; $c++) {
            $pen = $c == $s ? $dc[$c] * $run : $tc[$s][$c];
            $best = max($best, $ev[$i][$c] - $pen + $this->go($ev, $tc, $dc, $i + 1, $c, $c == $s ? $run + 1 : 1));
        }
        return $best;
    }

    function maxScore($events, $transitionCost, $decay) {
        $best = PHP_INT_MIN;
        for ($s = 0; $s < 3; $s++) $best = max($best, $events[0][$s] + $this->go($events, $transitionCost, $decay, 1, $s, 1));
        return $best;
    }
}
*/

class Solution {
    function maxScore($events, $transitionCost, $decay) {
        $n = count($events);
        $best = [array_fill(0, $n + 2, 0), array_fill(0, $n + 2, 0), array_fill(0, $n + 2, 0)];
        for ($s = 0; $s < 3; $s++) $best[$s][1] = $events[0][$s];
        for ($i = 1; $i < $n; $i++) {
            $mx = [];
            for ($p = 0; $p < 3; $p++) $mx[$p] = max(array_slice($best[$p], 1, $i));
            for ($s = 0; $s < 3; $s++) {
                $d = $decay[$s];
                $e = $events[$i][$s];
                for ($k = $i; $k >= 1; $k--) $best[$s][$k + 1] = $best[$s][$k] - $d * $k + $e;
                $sw = PHP_INT_MIN;
                for ($p = 0; $p < 3; $p++)
                    if ($p != $s) $sw = max($sw, $mx[$p] - $transitionCost[$p][$s]);
                $best[$s][1] = $sw + $e;
            }
        }
        $ans = PHP_INT_MIN;
        for ($s = 0; $s < 3; $s++) $ans = max($ans, max(array_slice($best[$s], 1, $n)));
        return $ans;
    }
}
