/*
Brute Force

class Solution {
    function reorderList($head) {
        $cur = $head;
        while ($cur !== null && $cur->next !== null && $cur->next->next !== null) {
            $prev = $cur;
            while ($prev->next->next !== null) $prev = $prev->next;
            $last = $prev->next;
            $prev->next = null;
            $last->next = $cur->next;
            $cur->next = $last;
            $cur = $last->next;
        }
    }
}
*/

/*
Better Approach

class Solution {
    function reorderList($head) {
        $nodes = [];
        for ($p = $head; $p !== null; $p = $p->next) $nodes[] = $p;
        $i = 0;
        $j = count($nodes) - 1;
        while ($i < $j) {
            $nodes[$i]->next = $nodes[$j];
            $i++;
            if ($i == $j) break;
            $nodes[$j]->next = $nodes[$i];
            $j--;
        }
        $nodes[$i]->next = null;
    }
}
*/

class Solution {
    function reorderList($head) {
        $slow = $head;
        $fast = $head;
        while ($fast->next !== null && $fast->next->next !== null) {
            $slow = $slow->next;
            $fast = $fast->next->next;
        }
        $prev = null;
        $cur = $slow->next;
        $slow->next = null;
        while ($cur !== null) {
            $nxt = $cur->next;
            $cur->next = $prev;
            $prev = $cur;
            $cur = $nxt;
        }
        $first = $head;
        $second = $prev;
        while ($second !== null) {
            $a = $first->next;
            $b = $second->next;
            $first->next = $second;
            $second->next = $a;
            $first = $a;
            $second = $b;
        }
    }
}
