/*
Brute Force

class Solution {
    function mergeKLists($lists) {
        $values = [];
        foreach ($lists as $head)
            for ($curr = $head; $curr; $curr = $curr->next) $values[] = $curr->val;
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
    function mergeTwo($first, $second) {
        $dummy = new ListNode(0);
        $tail = $dummy;
        while ($first && $second) {
            if ($first->val <= $second->val) {
                $tail->next = $first;
                $first = $first->next;
            } else {
                $tail->next = $second;
                $second = $second->next;
            }
            $tail = $tail->next;
        }
        $tail->next = $first ? $first : $second;
        return $dummy->next;
    }

    function mergeKLists($lists) {
        $result = null;
        foreach ($lists as $head) $result = $this->mergeTwo($result, $head);
        return $result;
    }
}
*/

class Solution {
    function mergeKLists($lists) {
        $heap = new SplPriorityQueue();
        $order = PHP_INT_MAX;
        foreach ($lists as $head)
            if ($head) $heap->insert($head, [-$head->val, $order--]);
        $dummy = new ListNode(0);
        $tail = $dummy;
        while (!$heap->isEmpty()) {
            $smallest = $heap->extract();
            $tail->next = $smallest;
            $tail = $smallest;
            if ($smallest->next) $heap->insert($smallest->next, [-$smallest->next->val, $order--]);
        }
        return $dummy->next;
    }
}
