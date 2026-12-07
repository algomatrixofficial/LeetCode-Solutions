/*
Brute Force

class Solution {
    function minOperations($nums) {
        $a = $nums;
        $n = count($a);
        $half = intdiv($n, 2);
        $ops = 0;
        while (true) {
            $i = 0;
            while ($i < $half && $a[$i] == $a[$n - 1 - $i]) $i++;
            if ($i == $half) return $ops;
            $x = $a[$i];
            $y = $a[$n - 1 - $i];
            foreach ($a as $j => $v) if ($v == $x) $a[$j] = $y;
            $ops++;
        }
    }
}
*/

/*
Better Approach

class Solution {
    function minOperations($nums) {
        $n = count($nums);
        $adj = [];
        for ($i = 0; $i < intdiv($n, 2); $i++) {
            $x = $nums[$i];
            $y = $nums[$n - 1 - $i];
            if ($x == $y) continue;
            $adj[$x][] = $y;
            $adj[$y][] = $x;
        }
        $seen = [];
        $ops = 0;
        foreach ($adj as $start => $_) {
            if (isset($seen[$start])) continue;
            $seen[$start] = true;
            $stack = [$start];
            $size = 0;
            while ($stack) {
                $v = array_pop($stack);
                $size++;
                foreach ($adj[$v] as $w) {
                    if (isset($seen[$w])) continue;
                    $seen[$w] = true;
                    $stack[] = $w;
                }
            }
            $ops += $size - 1;
        }
        return $ops;
    }
}
*/

class Solution {
    var $parent = [];

    function find($x) {
        if (!isset($this->parent[$x])) $this->parent[$x] = $x;
        while ($this->parent[$x] != $x) {
            $this->parent[$x] = $this->parent[$this->parent[$x]];
            $x = $this->parent[$x];
        }
        return $x;
    }

    function minOperations($nums) {
        $this->parent = [];
        $n = count($nums);
        $ops = 0;
        for ($i = 0; $i < intdiv($n, 2); $i++) {
            $a = $this->find($nums[$i]);
            $b = $this->find($nums[$n - 1 - $i]);
            if ($a != $b) {
                $this->parent[$a] = $b;
                $ops++;
            }
        }
        return $ops;
    }
}
