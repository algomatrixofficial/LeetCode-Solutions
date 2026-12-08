/*
Brute Force

class Solution {
    function deleteDuplicates($head) {
        if ($head === null) return null;
        $vals = [$head->val];
        for ($curr = $head->next; $curr !== null; $curr = $curr->next)
            if ($curr->val != end($vals)) $vals[] = $curr->val;
        $dummy = new ListNode(0);
        $tail = $dummy;
        foreach ($vals as $val) {
            $tail->next = new ListNode($val);
            $tail = $tail->next;
        }
        return $dummy->next;
    }
}
*/

/*
Better Approach

class Solution {
    function deleteDuplicates($head) {
        if ($head === null || $head->next === null) return $head;
        $head->next = $this->deleteDuplicates($head->next);
        if ($head->val == $head->next->val) $head->next = $head->next->next;
        return $head;
    }
}
*/

class Solution {
    function deleteDuplicates($head) {
        $curr = $head;
        while ($curr !== null && $curr->next !== null) {
            if ($curr->val == $curr->next->val) $curr->next = $curr->next->next;
            else $curr = $curr->next;
        }
        return $head;
    }
}