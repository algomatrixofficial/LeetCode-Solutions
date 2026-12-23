/*
Brute Force

class Solution {
    function allPossibleFBT($n) {
        if ($n % 2 == 0) return [];
        if ($n == 1) return [new TreeNode(0)];
        $res = [];
        for ($left = 1; $left < $n; $left += 2) {
            foreach ($this->allPossibleFBT($left) as $l)
                foreach ($this->allPossibleFBT($n - 1 - $left) as $r)
                    $res[] = new TreeNode(0, $l, $r);
        }
        return $res;
    }
}
*/

/*
Better Approach

class Solution {
    var $memo = [];

    function allPossibleFBT($n) {
        if ($n % 2 == 0) return [];
        if ($n == 1) return [new TreeNode(0)];
        if (isset($this->memo[$n])) return $this->memo[$n];
        $res = [];
        for ($left = 1; $left < $n; $left += 2) {
            foreach ($this->allPossibleFBT($left) as $l)
                foreach ($this->allPossibleFBT($n - 1 - $left) as $r)
                    $res[] = new TreeNode(0, $l, $r);
        }
        return $this->memo[$n] = $res;
    }
}
*/

class Solution {
    function allPossibleFBT($n) {
        if ($n % 2 == 0) return [];
        $dp = array_fill(0, $n + 1, []);
        $dp[1] = [new TreeNode(0)];
        for ($size = 3; $size <= $n; $size += 2) {
            for ($left = 1; $left < $size; $left += 2) {
                foreach ($dp[$left] as $l)
                    foreach ($dp[$size - 1 - $left] as $r)
                        $dp[$size][] = new TreeNode(0, $l, $r);
            }
        }
        return $dp[$n];
    }
}
