/*
Brute Force

class Solution {
    function mergeTwoLists($list1, $list2) {
        $v = [];
        for ($p = $list1; $p !== null; $p = $p->next) $v[] = $p->val;
        for ($p = $list2; $p !== null; $p = $p->next) $v[] = $p->val;
        sort($v);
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
    function mergeTwoLists($list1, $list2) {
        if ($list1 === null) return $list2;
        if ($list2 === null) return $list1;
        if ($list1->val <= $list2->val) {
            $list1->next = $this->mergeTwoLists($list1->next, $list2);
            return $list1;
        }
        $list2->next = $this->mergeTwoLists($list1, $list2->next);
        return $list2;
    }
}
*/

class Solution {
    function mergeTwoLists($list1, $list2) {
        $dummy = new ListNode(0);
        $cur = $dummy;
        while ($list1 !== null && $list2 !== null) {
            if ($list1->val <= $list2->val) {
                $cur->next = $list1;
                $list1 = $list1->next;
            } else {
                $cur->next = $list2;
                $list2 = $list2->next;
            }
            $cur = $cur->next;
        }
        $cur->next = $list1 !== null ? $list1 : $list2;
        return $dummy->next;
    }
}
