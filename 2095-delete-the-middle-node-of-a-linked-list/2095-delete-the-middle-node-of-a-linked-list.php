/*
Brute Force

class Solution {
    function deleteMiddle($head) {
        if ($head->next === null) return null;
        $nodes = [];
        for ($curr = $head; $curr !== null; $curr = $curr->next) $nodes[] = $curr;
        $mid = intdiv(count($nodes), 2);
        $nodes[$mid - 1]->next = $nodes[$mid]->next;
        return $head;
    }
}
*/

/*
Better Approach

class Solution {
    function deleteMiddle($head) {
        if ($head->next === null) return null;
        $n = 0;
        for ($curr = $head; $curr !== null; $curr = $curr->next) $n++;
        $curr = $head;
        for ($i = 0; $i < intdiv($n, 2) - 1; $i++) $curr = $curr->next;
        $curr->next = $curr->next->next;
        return $head;
    }
}
*/

class Solution {
    function deleteMiddle($head) {
        if ($head->next === null) return null;
        $slow = $head;
        $fast = $head->next->next;
        while ($fast !== null && $fast->next !== null) {
            $slow = $slow->next;
            $fast = $fast->next->next;
        }
        $slow->next = $slow->next->next;
        return $head;
    }
}