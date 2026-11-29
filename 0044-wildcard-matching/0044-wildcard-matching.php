/*
Brute Force

class Solution {
    function isMatch($s, $p) {
        return $this->go($s, $p, 0, 0);
    }

    function go($s, $p, $i, $j) {
        if ($j == strlen($p)) return $i == strlen($s);
        if ($p[$j] == '*') return $this->go($s, $p, $i, $j + 1) || ($i < strlen($s) && $this->go($s, $p, $i + 1, $j));
        return $i < strlen($s) && ($p[$j] == '?' || $p[$j] == $s[$i]) && $this->go($s, $p, $i + 1, $j + 1);
    }
}
*/

/*
Better Approach

class Solution {
    function isMatch($s, $p) {
        $m = strlen($s);
        $n = strlen($p);
        $dp = array_fill(0, $m + 1, array_fill(0, $n + 1, false));
        $dp[0][0] = true;
        for ($j = 1; $j <= $n; $j++) $dp[0][$j] = $dp[0][$j - 1] && $p[$j - 1] == '*';
        for ($i = 1; $i <= $m; $i++) {
            for ($j = 1; $j <= $n; $j++) {
                if ($p[$j - 1] == '*') $dp[$i][$j] = $dp[$i][$j - 1] || $dp[$i - 1][$j];
                else $dp[$i][$j] = $dp[$i - 1][$j - 1] && ($p[$j - 1] == '?' || $p[$j - 1] == $s[$i - 1]);
            }
        }
        return $dp[$m][$n];
    }
}
*/

class Solution {
    function isMatch($s, $p) {
        $i = 0;
        $j = 0;
        $star = -1;
        $mark = 0;
        $m = strlen($s);
        $n = strlen($p);
        while ($i < $m) {
            if ($j < $n && ($p[$j] == '?' || $p[$j] == $s[$i])) {
                $i++;
                $j++;
            } elseif ($j < $n && $p[$j] == '*') {
                $star = $j++;
                $mark = $i;
            } elseif ($star != -1) {
                $j = $star + 1;
                $i = ++$mark;
            } else {
                return false;
            }
        }
        while ($j < $n && $p[$j] == '*') $j++;
        return $j == $n;
    }
}
