/*
Brute Force

class Solution {
    function mergeKLists($lists) {
        $values = [];
        foreach ($lists as $head)
            for ($curr = $head; $curr !== null; $curr = $curr->next) $values[] = $curr->val;
        sort($values);
        $dummy = new ListNode(0);
        $tail = $dummy;
        foreach ($values as $val) {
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
    function mergeKLists($lists) {
        $result = null;
        foreach ($lists as $head) $result = $this->mergeTwo($result, $head);
        return $result;
    }

    function mergeTwo($first, $second) {
        $dummy = new ListNode(0);
        $tail = $dummy;
        while ($first !== null && $second !== null) {
            if ($first->val <= $second->val) {
                $tail->next = $first;
                $first = $first->next;
            } else {
                $tail->next = $second;
                $second = $second->next;
            }
            $tail = $tail->next;
        }
        $tail->next = $first ?? $second;
        return $dummy->next;
    }
}
*/

class Solution {
    function mergeKLists($lists) {
        $heap = new SplMinHeap();
        $id = 0;
        foreach ($lists as $head) {
            if ($head !== null) $heap->insert([$head->val, $id++, $head]);
        }
        $dummy = new ListNode(0);
        $tail = $dummy;
        while (!$heap->isEmpty()) {
            $smallest = $heap->extract()[2];
            $tail->next = $smallest;
            $tail = $smallest;
            if ($smallest->next !== null) $heap->insert([$smallest->next->val, $id++, $smallest->next]);
        }
        return $dummy->next;
    }
}