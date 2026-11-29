/*
Brute Force

class Solution {
    function isMatch($s, $p) {
        return $this->match($s, $p, 0, 0);
    }

    function match($s, $p, $i, $j) {
        if ($j == strlen($p)) return $i == strlen($s);
        $first = $i < strlen($s) && ($p[$j] == $s[$i] || $p[$j] == '.');
        if ($j + 1 < strlen($p) && $p[$j + 1] == '*') return $this->match($s, $p, $i, $j + 2) || ($first && $this->match($s, $p, $i + 1, $j));
        return $first && $this->match($s, $p, $i + 1, $j + 1);
    }
}
*/

/*
Better Approach

class Solution {
    public $memo = [];

    function isMatch($s, $p) {
        $this->memo = [];
        return $this->match($s, $p, 0, 0);
    }

    function match($s, $p, $i, $j) {
        $key = $i * 100 + $j;
        if (isset($this->memo[$key])) return $this->memo[$key];
        if ($j == strlen($p)) {
            $ans = $i == strlen($s);
        } else {
            $first = $i < strlen($s) && ($p[$j] == $s[$i] || $p[$j] == '.');
            if ($j + 1 < strlen($p) && $p[$j + 1] == '*') $ans = $this->match($s, $p, $i, $j + 2) || ($first && $this->match($s, $p, $i + 1, $j));
            else $ans = $first && $this->match($s, $p, $i + 1, $j + 1);
        }
        $this->memo[$key] = $ans;
        return $ans;
    }
}
*/

class Solution {
    function isMatch($s, $p) {
        $m = strlen($s);
        $n = strlen($p);
        $dp = array_fill(0, $m + 1, array_fill(0, $n + 2, false));
        $dp[$m][$n] = true;
        for ($i = $m; $i >= 0; $i--) {
            for ($j = $n - 1; $j >= 0; $j--) {
                $first = $i < $m && ($p[$j] == $s[$i] || $p[$j] == '.');
                if ($j + 1 < $n && $p[$j + 1] == '*') $dp[$i][$j] = $dp[$i][$j + 2] || ($first && $dp[$i + 1][$j]);
                else $dp[$i][$j] = $first && $dp[$i + 1][$j + 1];
            }
        }
        return $dp[0][0];
    }
}
