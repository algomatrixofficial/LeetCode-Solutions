/*
Brute Force

class Solution {
    function decodeString($s) {
        while (($close = strpos($s, ']')) !== false) {
            $open = strrpos(substr($s, 0, $close), '[');
            $start = $open;
            while ($start > 0 && ctype_digit($s[$start - 1])) $start--;
            $k = intval(substr($s, $start, $open - $start));
            $s = substr($s, 0, $start) . str_repeat(substr($s, $open + 1, $close - $open - 1), $k) . substr($s, $close + 1);
        }
        return $s;
    }
}
*/

/*
Better Approach

class Solution {
    public $i = 0;

    function decodeString($s) {
        $this->i = 0;
        return $this->decode($s);
    }

    function decode($s) {
        $res = '';
        while ($this->i < strlen($s) && $s[$this->i] != ']') {
            if (ctype_digit($s[$this->i])) {
                $k = 0;
                while (ctype_digit($s[$this->i])) $k = $k * 10 + intval($s[$this->i++]);
                $this->i++;
                $inner = $this->decode($s);
                $this->i++;
                $res .= str_repeat($inner, $k);
            } else {
                $res .= $s[$this->i++];
            }
        }
        return $res;
    }
}
*/

class Solution {
    function decodeString($s) {
        $stack = [];
        $cur = '';
        $k = 0;
        for ($i = 0; $i < strlen($s); $i++) {
            $c = $s[$i];
            if (ctype_digit($c)) {
                $k = $k * 10 + intval($c);
            } elseif ($c == '[') {
                $stack[] = [$cur, $k];
                $cur = '';
                $k = 0;
            } elseif ($c == ']') {
                [$prev, $times] = array_pop($stack);
                $cur = $prev . str_repeat($cur, $times);
            } else {
                $cur .= $c;
            }
        }
        return $cur;
    }
}
