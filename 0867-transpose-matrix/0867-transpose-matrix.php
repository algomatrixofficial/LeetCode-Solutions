/*
Brute Force

class Solution {
    function transpose($matrix) {
        $m = count($matrix);
        $n = count($matrix[0]);
        $res = [];
        for ($col = 0; $col < $n; $col++) {
            $row = [];
            for ($i = 0; $i < $m; $i++)
                for ($j = 0; $j < $n; $j++)
                    if ($j == $col) $row[] = $matrix[$i][$j];
            $res[] = $row;
        }
        return $res;
    }
}
*/

/*
Better Approach

class Solution {
    function transpose($matrix) {
        $m = count($matrix);
        $n = count($matrix[0]);
        $res = [];
        for ($j = 0; $j < $n; $j++) {
            $row = [];
            for ($i = 0; $i < $m; $i++) $row[] = $matrix[$i][$j];
            $res[] = $row;
        }
        return $res;
    }
}
*/

class Solution {
    function transpose($matrix) {
        $m = count($matrix);
        $n = count($matrix[0]);
        $res = array_fill(0, $n, array_fill(0, $m, 0));
        for ($i = 0; $i < $m; $i++)
            for ($j = 0; $j < $n; $j++)
                $res[$j][$i] = $matrix[$i][$j];
        return $res;
    }
}
