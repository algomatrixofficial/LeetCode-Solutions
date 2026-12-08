/*
Brute Force

class Solution {
    function trap($height) {
        $n = count($height);
        $total = 0;
        for ($i = 0; $i < $n; $i++) {
            $leftMax = 0;
            $rightMax = 0;
            for ($j = 0; $j <= $i; $j++) $leftMax = max($leftMax, $height[$j]);
            for ($j = $i; $j < $n; $j++) $rightMax = max($rightMax, $height[$j]);
            $total += min($leftMax, $rightMax) - $height[$i];
        }
        return $total;
    }
}
*/

/*
Better Approach

class Solution {
    function trap($height) {
        $n = count($height);
        $prefixMax = array_fill(0, $n, 0);
        $suffixMax = array_fill(0, $n, 0);
        $prefixMax[0] = $height[0];
        for ($i = 1; $i < $n; $i++) $prefixMax[$i] = max($prefixMax[$i - 1], $height[$i]);
        $suffixMax[$n - 1] = $height[$n - 1];
        for ($i = $n - 2; $i >= 0; $i--) $suffixMax[$i] = max($suffixMax[$i + 1], $height[$i]);
        $total = 0;
        for ($i = 0; $i < $n; $i++) $total += min($prefixMax[$i], $suffixMax[$i]) - $height[$i];
        return $total;
    }
}
*/

class Solution {
    function trap($height) {
        $left = 0;
        $right = count($height) - 1;
        $leftMax = 0;
        $rightMax = 0;
        $total = 0;
        while ($left < $right) {
            if ($height[$left] <= $height[$right]) {
                if ($leftMax > $height[$left]) $total += $leftMax - $height[$left];
                else $leftMax = $height[$left];
                $left++;
            } else {
                if ($rightMax > $height[$right]) $total += $rightMax - $height[$right];
                else $rightMax = $height[$right];
                $right--;
            }
        }
        return $total;
    }
}