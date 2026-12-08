/*
Brute Force

class Solution {
    function removeNthFromEnd($head, $n) {
        $count = 0;
        for ($curr = $head; $curr !== null; $curr = $curr->next) $count++;
        if ($count == $n) return $head->next;
        $curr = $head;
        for ($i = 0; $i < $count - $n - 1; $i++) $curr = $curr->next;
        $curr->next = $curr->next->next;
        return $head;
    }
}
*/

/*
Better Approach

class Solution {
    function removeNthFromEnd($head, $n) {
        $nodes = [];
        for ($curr = $head; $curr !== null; $curr = $curr->next) $nodes[] = $curr;
        $index = count($nodes) - $n;
        if ($index == 0) return $head->next;
        $nodes[$index - 1]->next = $nodes[$index]->next;
        return $head;
    }
}
*/

class Solution {
    function removeNthFromEnd($head, $n) {
        $dummy = new ListNode(0, $head);
        $slow = $dummy;
        $fast = $dummy;
        for ($i = 0; $i < $n; $i++) $fast = $fast->next;
        while ($fast->next !== null) {
            $slow = $slow->next;
            $fast = $fast->next;
        }
        $slow->next = $slow->next->next;
        return $dummy->next;
    }
}