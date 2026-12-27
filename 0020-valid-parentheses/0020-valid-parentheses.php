/*
Brute Force

class Solution {
    function isValid($s) {
        $found = true;
        while ($found) {
            $found = false;
            for ($i = 0; $i + 1 < strlen($s); $i++) {
                $two = substr($s, $i, 2);
                if ($two == "()" || $two == "[]" || $two == "{}") {
                    $s = substr($s, 0, $i) . substr($s, $i + 2);
                    $found = true;
                    break;
                }
            }
        }
        return strlen($s) == 0;
    }
}
*/

/*
Better Approach

class Solution {
    function isValid($s) {
        $stack = [];
        for ($i = 0; $i < strlen($s); $i++) {
            $val = $s[$i];
            if ($val == '(' || $val == '[' || $val == '{') $stack[] = $val;
            else {
                if (empty($stack)) return false;
                $two = array_pop($stack) . $val;
                if ($two != "()" && $two != "[]" && $two != "{}") return false;
            }
        }
        return empty($stack);
    }
}
*/

class Solution {
    function isValid($s) {
        if (strlen($s) % 2 == 1) return false;
        $stack = [];
        for ($i = 0; $i < strlen($s); $i++) {
            $val = $s[$i];
            if ($val == '(') $stack[] = ')';
            elseif ($val == '[') $stack[] = ']';
            elseif ($val == '{') $stack[] = '}';
            elseif (empty($stack) || array_pop($stack) != $val) return false;
        }
        return empty($stack);
    }
}
