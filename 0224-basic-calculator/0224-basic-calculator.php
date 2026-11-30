/*
Brute Force

class Solution {
    public $i = 0;

    function calculate($s) {
        $this->i = 0;
        return $this->parse($s);
    }

    function parse($s) {
        $res = 0;
        $sign = 1;
        $n = strlen($s);
        while ($this->i < $n) {
            $c = $s[$this->i];
            if (ctype_digit($c)) {
                $num = 0;
                while ($this->i < $n && ctype_digit($s[$this->i])) $num = $num * 10 + intval($s[$this->i++]);
                $res += $sign * $num;
                continue;
            }
            if ($c == '+') $sign = 1;
            elseif ($c == '-') $sign = -1;
            elseif ($c == '(') {
                $this->i++;
                $res += $sign * $this->parse($s);
                continue;
            } elseif ($c == ')') {
                $this->i++;
                return $res;
            }
            $this->i++;
        }
        return $res;
    }
}
*/

/*
Better Approach

class Solution {
    function calculate($s) {
        $signs = [1];
        $sign = 1;
        $res = 0;
        $n = strlen($s);
        for ($i = 0; $i < $n; $i++) {
            $c = $s[$i];
            if ($c == '+') $sign = end($signs);
            elseif ($c == '-') $sign = -end($signs);
            elseif ($c == '(') $signs[] = $sign;
            elseif ($c == ')') array_pop($signs);
            elseif (ctype_digit($c)) {
                $num = 0;
                while ($i < $n && ctype_digit($s[$i])) $num = $num * 10 + intval($s[$i++]);
                $i--;
                $res += $sign * $num;
            }
        }
        return $res;
    }
}
*/

class Solution {
    function calculate($s) {
        $st = [];
        $res = 0;
        $sign = 1;
        $num = 0;
        $n = strlen($s);
        for ($i = 0; $i < $n; $i++) {
            $c = $s[$i];
            if (ctype_digit($c)) {
                $num = $num * 10 + intval($c);
            } elseif ($c == '+' || $c == '-') {
                $res += $sign * $num;
                $num = 0;
                $sign = $c == '+' ? 1 : -1;
            } elseif ($c == '(') {
                $st[] = $res;
                $st[] = $sign;
                $res = 0;
                $sign = 1;
            } elseif ($c == ')') {
                $res += $sign * $num;
                $num = 0;
                $res *= array_pop($st);
                $res += array_pop($st);
            }
        }
        return $res + $sign * $num;
    }
}
