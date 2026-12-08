/*
Brute Force

class Solution {
    function rotateRight($head, $k) {
        if ($head === null || $head->next === null) return $head;
        for ($move = 1; $move <= $k; $move++) {
            $prev = $head;
            while ($prev->next->next !== null) $prev = $prev->next;
            $last = $prev->next;
            $prev->next = null;
            $last->next = $head;
            $head = $last;
        }
        return $head;
    }
}
*/

/*
Better Approach

class Solution {
    function rotateRight($head, $k) {
        if ($head === null || $head->next === null) return $head;
        $n = 0;
        for ($curr = $head; $curr !== null; $curr = $curr->next) $n++;
        $k = $k % $n;
        for ($move = 1; $move <= $k; $move++) {
            $prev = $head;
            while ($prev->next->next !== null) $prev = $prev->next;
            $last = $prev->next;
            $prev->next = null;
            $last->next = $head;
            $head = $last;
        }
        return $head;
    }
}
*/

class Solution {
    function rotateRight($head, $k) {
        if ($head === null || $head->next === null) return $head;
        $len = 1;
        $tail = $head;
        while ($tail->next !== null) {
            $tail = $tail->next;
            $len++;
        }
        $k = $k % $len;
        if ($k == 0) return $head;
        $tail->next = $head;
        $newTail = $head;
        for ($i = 0; $i < $len - $k - 1; $i++) $newTail = $newTail->next;
        $head = $newTail->next;
        $newTail->next = null;
        return $head;
    }
}