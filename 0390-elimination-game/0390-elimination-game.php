/*
Brute Force

class Solution {
    function lastRemaining($n) {
        $v = range(1, $n);
        $left = true;
        while (count($v) > 1) {
            $start = ($left || count($v) % 2 == 1) ? 1 : 0;
            $next = [];
            for ($i = $start; $i < count($v); $i += 2) $next[] = $v[$i];
            $v = $next;
            $left = !$left;
        }
        return $v[0];
    }
}
*/

/*
Better Approach

class Solution {
    function lastRemaining($n) {
        if ($n == 1) return 1;
        return 2 * (intdiv($n, 2) + 1 - $this->lastRemaining(intdiv($n, 2)));
    }
}
*/

class Solution {
    function lastRemaining($n) {
        $head = 1;
        $step = 1;
        $remaining = $n;
        $left = true;
        while ($remaining > 1) {
            if ($left || $remaining % 2 == 1) $head += $step;
            $remaining = intdiv($remaining, 2);
            $step *= 2;
            $left = !$left;
        }
        return $head;
    }
}
