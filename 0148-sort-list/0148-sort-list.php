/*
Brute Force

class Solution {
    function sortList($head) {
        $dummy = new ListNode(0);
        $curr = $head;
        while ($curr !== null) {
            $next = $curr->next;
            $prev = $dummy;
            while ($prev->next !== null && $prev->next->val < $curr->val) $prev = $prev->next;
            $curr->next = $prev->next;
            $prev->next = $curr;
            $curr = $next;
        }
        return $dummy->next;
    }
}
*/

/*
Better Approach

class Solution {
    function sortList($head) {
        $values = [];
        for ($curr = $head; $curr !== null; $curr = $curr->next) $values[] = $curr->val;
        sort($values);
        $i = 0;
        for ($curr = $head; $curr !== null; $curr = $curr->next) $curr->val = $values[$i++];
        return $head;
    }
}
*/

class Solution {
    function sortList($head) {
        if ($head === null || $head->next === null) return $head;
        $middle = $this->findMiddle($head);
        $right = $middle->next;
        $middle->next = null;
        $left = $this->sortList($head);
        $right = $this->sortList($right);
        return $this->merge($left, $right);
    }

    function findMiddle($head) {
        $slow = $head;
        $fast = $head->next;
        while ($fast !== null && $fast->next !== null) {
            $slow = $slow->next;
            $fast = $fast->next->next;
        }
        return $slow;
    }

    function merge($left, $right) {
        $dummy = new ListNode(0);
        $tail = $dummy;
        while ($left !== null && $right !== null) {
            if ($left->val <= $right->val) {
                $tail->next = $left;
                $left = $left->next;
            } else {
                $tail->next = $right;
                $right = $right->next;
            }
            $tail = $tail->next;
        }
        $tail->next = $left ?? $right;
        return $dummy->next;
    }
}