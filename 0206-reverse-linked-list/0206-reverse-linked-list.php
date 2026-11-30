/*
Brute Force

class Solution {
    function reverseList($head) {
        $v = [];
        for ($p = $head; $p !== null; $p = $p->next) $v[] = $p->val;
        $p = $head;
        for ($i = count($v) - 1; $i >= 0; $i--) {
            $p->val = $v[$i];
            $p = $p->next;
        }
        return $head;
    }
}
*/

/*
Better Approach

class Solution {
    function reverseList($head) {
        if ($head === null || $head->next === null) return $head;
        $rest = $this->reverseList($head->next);
        $head->next->next = $head;
        $head->next = null;
        return $rest;
    }
}
*/

class Solution {
    function reverseList($head) {
        $prev = null;
        while ($head !== null) {
            $nxt = $head->next;
            $head->next = $prev;
            $prev = $head;
            $head = $nxt;
        }
        return $prev;
    }
}
