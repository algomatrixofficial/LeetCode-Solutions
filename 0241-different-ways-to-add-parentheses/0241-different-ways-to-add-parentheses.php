/*
Brute Force

class Solution {
    function diffWaysToCompute($expression) {
        $res = [];
        for ($i = 0; $i < strlen($expression); $i++) {
            $c = $expression[$i];
            if ($c == '+' || $c == '-' || $c == '*') {
                foreach ($this->diffWaysToCompute(substr($expression, 0, $i)) as $a) {
                    foreach ($this->diffWaysToCompute(substr($expression, $i + 1)) as $b) {
                        $res[] = $c == '+' ? $a + $b : ($c == '-' ? $a - $b : $a * $b);
                    }
                }
            }
        }
        if (empty($res)) $res[] = intval($expression);
        return $res;
    }
}
*/

/*
Better Approach

class Solution {
    public $memo = [];

    function diffWaysToCompute($expression) {
        if (isset($this->memo[$expression])) return $this->memo[$expression];
        $res = [];
        for ($i = 0; $i < strlen($expression); $i++) {
            $c = $expression[$i];
            if ($c == '+' || $c == '-' || $c == '*') {
                foreach ($this->diffWaysToCompute(substr($expression, 0, $i)) as $a) {
                    foreach ($this->diffWaysToCompute(substr($expression, $i + 1)) as $b) {
                        $res[] = $c == '+' ? $a + $b : ($c == '-' ? $a - $b : $a * $b);
                    }
                }
            }
        }
        if (empty($res)) $res[] = intval($expression);
        $this->memo[$expression] = $res;
        return $res;
    }
}
*/

class Solution {
    function diffWaysToCompute($expression) {
        $nums = [];
        $ops = [];
        $num = 0;
        for ($i = 0; $i < strlen($expression); $i++) {
            $c = $expression[$i];
            if (ctype_digit($c)) {
                $num = $num * 10 + intval($c);
            } else {
                $nums[] = $num;
                $ops[] = $c;
                $num = 0;
            }
        }
        $nums[] = $num;
        $n = count($nums);
        $dp = array_fill(0, $n, array_fill(0, $n, []));
        for ($i = 0; $i < $n; $i++) $dp[$i][$i] = [$nums[$i]];
        for ($len = 2; $len <= $n; $len++) {
            for ($i = 0; $i + $len - 1 < $n; $i++) {
                $j = $i + $len - 1;
                for ($k = $i; $k < $j; $k++) {
                    $op = $ops[$k];
                    foreach ($dp[$i][$k] as $a) {
                        foreach ($dp[$k + 1][$j] as $b) {
                            $dp[$i][$j][] = $op == '+' ? $a + $b : ($op == '-' ? $a - $b : $a * $b);
                        }
                    }
                }
            }
        }
        return $dp[0][$n - 1];
    }
}
