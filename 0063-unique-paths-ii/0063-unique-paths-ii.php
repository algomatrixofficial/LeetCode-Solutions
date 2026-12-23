/*
Brute Force

class Solution {
    function uniquePathsWithObstacles($obstacleGrid) {
        return $this->paths($obstacleGrid, 0, 0);
    }

    function paths($g, $i, $j) {
        $m = count($g);
        $n = count($g[0]);
        if ($i >= $m || $j >= $n || $g[$i][$j] == 1) return 0;
        if ($i == $m - 1 && $j == $n - 1) return 1;
        return $this->paths($g, $i + 1, $j) + $this->paths($g, $i, $j + 1);
    }
}
*/

/*
Better Approach

class Solution {
    function uniquePathsWithObstacles($obstacleGrid) {
        $memo = [];
        return $this->paths($obstacleGrid, 0, 0, $memo);
    }

    function paths($g, $i, $j, &$memo) {
        $m = count($g);
        $n = count($g[0]);
        if ($i >= $m || $j >= $n || $g[$i][$j] == 1) return 0;
        if ($i == $m - 1 && $j == $n - 1) return 1;
        $key = $i * $n + $j;
        if (!isset($memo[$key])) {
            $memo[$key] = $this->paths($g, $i + 1, $j, $memo) + $this->paths($g, $i, $j + 1, $memo);
        }
        return $memo[$key];
    }
}
*/

class Solution {
    function uniquePathsWithObstacles($obstacleGrid) {
        $n = count($obstacleGrid[0]);
        $dp = array_fill(0, $n, 0);
        $dp[0] = 1;
        foreach ($obstacleGrid as $row) {
            for ($j = 0; $j < $n; $j++) {
                if ($row[$j] == 1) $dp[$j] = 0;
                elseif ($j > 0) $dp[$j] += $dp[$j - 1];
            }
        }
        return $dp[$n - 1];
    }
}
