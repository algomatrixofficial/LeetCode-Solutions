/*
Brute Force

class Solution {
    function removeElements($head, $val) {
        $v = [];
        for ($p = $head; $p !== null; $p = $p->next)
            if ($p->val != $val) $v[] = $p->val;
        $dummy = new ListNode(0);
        $cur = $dummy;
        foreach ($v as $x) {
            $cur->next = new ListNode($x);
            $cur = $cur->next;
        }
        return $dummy->next;
    }
}
*/

/*
Better Approach

class Solution {
    function removeElements($head, $val) {
        if ($head === null) return null;
        $head->next = $this->removeElements($head->next, $val);
        return $head->val == $val ? $head->next : $head;
    }
}
*/

class Solution {
    function removeElements($head, $val) {
        $dummy = new ListNode(0);
        $dummy->next = $head;
        $cur = $dummy;
        while ($cur->next !== null) {
            if ($cur->next->val == $val) $cur->next = $cur->next->next;
            else $cur = $cur->next;
        }
        return $dummy->next;
    }
}
