/*
Brute Force

class Solution {
    function lengthOfLongestSubstring($s) {
        $n = strlen($s);
        $longest = 0;
        for ($left = 0; $left < $n; $left++) {
            $seen = [];
            for ($right = $left; $right < $n; $right++) {
                if (isset($seen[$s[$right]])) break;
                $seen[$s[$right]] = true;
                $longest = max($longest, $right - $left + 1);
            }
        }
        return $longest;
    }
}
*/

/*
Better Approach

class Solution {
    function lengthOfLongestSubstring($s) {
        $n = strlen($s);
        $seen = [];
        $left = 0;
        $longest = 0;
        for ($right = 0; $right < $n; $right++) {
            while (isset($seen[$s[$right]])) {
                unset($seen[$s[$left]]);
                $left++;
            }
            $seen[$s[$right]] = true;
            $longest = max($longest, $right - $left + 1);
        }
        return $longest;
    }
}
*/

class Solution {
    function lengthOfLongestSubstring($s) {
        $n = strlen($s);
        $last = array_fill(0, 128, -1);
        $left = 0;
        $longest = 0;
        for ($right = 0; $right < $n; $right++) {
            $c = ord($s[$right]);
            if ($last[$c] >= $left) $left = $last[$c] + 1;
            $last[$c] = $right;
            $longest = max($longest, $right - $left + 1);
        }
        return $longest;
    }
}
