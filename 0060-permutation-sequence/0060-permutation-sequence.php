/*
Brute Force

class Solution {
    function getPermutation($n, $k) {
        $s = range(1, $n);
        for ($t = 1; $t < $k; $t++) {
            $i = $n - 2;
            while ($i >= 0 && $s[$i] >= $s[$i + 1]) $i--;
            $j = $n - 1;
            while ($s[$j] <= $s[$i]) $j--;
            $c = $s[$i];
            $s[$i] = $s[$j];
            $s[$j] = $c;
            $tail = array_reverse(array_slice($s, $i + 1));
            array_splice($s, $i + 1, count($tail), $tail);
        }
        return implode('', $s);
    }
}
*/

/*
Better Approach

class Solution {
    public $count = 0;
    public $cur = [];

    function getPermutation($n, $k) {
        $used = array_fill(0, $n + 1, false);
        $this->dfs($n, $k, $used);
        return implode('', $this->cur);
    }

    function dfs($n, $k, &$used) {
        if (count($this->cur) == $n) return ++$this->count == $k;
        for ($d = 1; $d <= $n; $d++) {
            if ($used[$d]) continue;
            $used[$d] = true;
            $this->cur[] = $d;
            if ($this->dfs($n, $k, $used)) return true;
            array_pop($this->cur);
            $used[$d] = false;
        }
        return false;
    }
}
*/

class Solution {
    function getPermutation($n, $k) {
        $fact = [1];
        for ($i = 1; $i <= $n; $i++) $fact[$i] = $fact[$i - 1] * $i;
        $digits = range(1, $n);
        $k--;
        $ans = '';
        for ($i = $n; $i >= 1; $i--) {
            $idx = intdiv($k, $fact[$i - 1]);
            $k %= $fact[$i - 1];
            $ans .= $digits[$idx];
            array_splice($digits, $idx, 1);
        }
        return $ans;
    }
}
