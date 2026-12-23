/*
Brute Force

class Solution {
    function searchMatrix($matrix, $target) {
        foreach ($matrix as $row)
            foreach ($row as $v)
                if ($v == $target) return true;
        return false;
    }
}
*/

/*
Better Approach

class Solution {
    function searchMatrix($matrix, $target) {
        foreach ($matrix as $row) {
            $lo = 0;
            $hi = count($row) - 1;
            while ($lo <= $hi) {
                $mid = intdiv($lo + $hi, 2);
                if ($row[$mid] == $target) return true;
                if ($row[$mid] < $target) $lo = $mid + 1;
                else $hi = $mid - 1;
            }
        }
        return false;
    }
}
*/

class Solution {
    function searchMatrix($matrix, $target) {
        $r = 0;
        $c = count($matrix[0]) - 1;
        while ($r < count($matrix) && $c >= 0) {
            if ($matrix[$r][$c] == $target) return true;
            if ($matrix[$r][$c] > $target) $c--;
            else $r++;
        }
        return false;
    }
}
