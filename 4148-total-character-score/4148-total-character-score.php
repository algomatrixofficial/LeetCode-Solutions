/*
Brute Force

class Solution {
    function calculateScore($word, $chars, $limits) {
        $score = 0;
        for ($i = 0; $i < strlen($chars); $i++) {
            $used = 0;
            for ($k = 0; $k < strlen($word); $k++)
                if ($word[$k] == $chars[$i] && $used < $limits[$i]) {
                    $used++;
                    $score++;
                }
        }
        return $score;
    }
}
*/

class Solution {
    function calculateScore($word, $chars, $limits) {
        $cnt = count_chars($word, 1);
        $score = 0;
        for ($i = 0; $i < strlen($chars); $i++) $score += min($cnt[ord($chars[$i])] ?? 0, $limits[$i]);
        return $score;
    }
}
