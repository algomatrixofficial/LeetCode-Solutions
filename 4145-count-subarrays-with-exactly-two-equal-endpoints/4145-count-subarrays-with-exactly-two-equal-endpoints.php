/*
Brute Force

class Solution {
    function countSubarrays($nums) {
        $n = count($nums);
        $count = 0;
        for ($i = 0; $i < $n; $i++)
            for ($j = $i + 1; $j < $n; $j++)
                if ($nums[$j] == $nums[$i]) {
                    $count++;
                    break;
                }
        return $count;
    }
}
*/

class Solution {
    function countSubarrays($nums) {
        sort($nums);
        $count = 0;
        $n = count($nums);
        for ($i = 1; $i < $n; $i++) {
            if ($nums[$i] == $nums[$i - 1]) $count++;
        }
        return $count;
    }
}
