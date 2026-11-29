/*
Brute Force

class Solution {
    function addTwoNumbers($l1, $l2) {
        $a = [];
        $b = [];
        for ($p = $l1; $p !== null; $p = $p->next) $a[] = $p->val;
        for ($p = $l2; $p !== null; $p = $p->next) $b[] = $p->val;
        $sum = [];
        $carry = 0;
        $n = max(count($a), count($b));
        for ($i = 0; $i < $n; $i++) {
            $s = $carry + ($a[$i] ?? 0) + ($b[$i] ?? 0);
            $sum[] = $s % 10;
            $carry = intdiv($s, 10);
        }
        if ($carry > 0) $sum[] = $carry;
        $dummy = new ListNode(0);
        $cur = $dummy;
        foreach ($sum as $d) {
            $cur->next = new ListNode($d);
            $cur = $cur->next;
        }
        return $dummy->next;
    }
}
*/

/*
Better Approach

class Solution {
    function addTwoNumbers($l1, $l2) {
        return $this->add($l1, $l2, 0);
    }

    function add($a, $b, $carry) {
        if ($a === null && $b === null && $carry == 0) return null;
        $s = $carry + ($a ? $a->val : 0) + ($b ? $b->val : 0);
        $node = new ListNode($s % 10);
        $node->next = $this->add($a ? $a->next : null, $b ? $b->next : null, intdiv($s, 10));
        return $node;
    }
}
*/

class Solution {
    function addTwoNumbers($l1, $l2) {
        $dummy = new ListNode(0);
        $cur = $dummy;
        $carry = 0;
        while ($l1 !== null || $l2 !== null || $carry != 0) {
            $s = $carry;
            if ($l1 !== null) {
                $s += $l1->val;
                $l1 = $l1->next;
            }
            if ($l2 !== null) {
                $s += $l2->val;
                $l2 = $l2->next;
            }
            $cur->next = new ListNode($s % 10);
            $cur = $cur->next;
            $carry = intdiv($s, 10);
        }
        return $dummy->next;
    }
}
