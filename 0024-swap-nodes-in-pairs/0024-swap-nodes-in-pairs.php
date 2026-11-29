/*
Brute Force

class Solution {
    function swapPairs($head) {
        $v = [];
        for ($p = $head; $p !== null; $p = $p->next) $v[] = $p->val;
        for ($i = 0; $i + 1 < count($v); $i += 2) {
            $t = $v[$i];
            $v[$i] = $v[$i + 1];
            $v[$i + 1] = $t;
        }
        $p = $head;
        foreach ($v as $x) {
            $p->val = $x;
            $p = $p->next;
        }
        return $head;
    }
}
*/

/*
Better Approach

class Solution {
    function swapPairs($head) {
        if ($head === null || $head->next === null) return $head;
        $second = $head->next;
        $head->next = $this->swapPairs($second->next);
        $second->next = $head;
        return $second;
    }
}
*/

class Solution {
    function swapPairs($head) {
        $dummy = new ListNode(0);
        $dummy->next = $head;
        $prev = $dummy;
        while ($prev->next !== null && $prev->next->next !== null) {
            $a = $prev->next;
            $b = $a->next;
            $a->next = $b->next;
            $b->next = $a;
            $prev->next = $b;
            $prev = $a;
        }
        return $dummy->next;
    }
}
