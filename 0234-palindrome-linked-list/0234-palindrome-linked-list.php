/*
Brute Force

class Solution {
    function isPalindrome($head) {
        $v = [];
        for ($p = $head; $p !== null; $p = $p->next) $v[] = $p->val;
        return $v == array_reverse($v);
    }
}
*/

/*
Better Approach

class Solution {
    function isPalindrome($head) {
        $st = [];
        for ($p = $head; $p !== null; $p = $p->next) $st[] = $p->val;
        for ($p = $head; $p !== null; $p = $p->next) {
            if ($p->val != array_pop($st)) return false;
        }
        return true;
    }
}
*/

class Solution {
    function isPalindrome($head) {
        $slow = $head;
        $fast = $head;
        while ($fast !== null && $fast->next !== null) {
            $slow = $slow->next;
            $fast = $fast->next->next;
        }
        $prev = null;
        while ($slow !== null) {
            $nxt = $slow->next;
            $slow->next = $prev;
            $prev = $slow;
            $slow = $nxt;
        }
        for ($a = $head, $b = $prev; $b !== null; $a = $a->next, $b = $b->next) {
            if ($a->val != $b->val) return false;
        }
        return true;
    }
}
