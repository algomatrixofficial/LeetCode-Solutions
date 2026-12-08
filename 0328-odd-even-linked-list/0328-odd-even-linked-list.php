/*
Brute Force

class Solution {
    function oddEvenList($head) {
        if ($head === null) return $head;
        $values = [];
        $curr = $head;
        while ($curr !== null && $curr->next !== null) {
            $values[] = $curr->val;
            $curr = $curr->next->next;
        }
        if ($curr !== null) $values[] = $curr->val;
        $curr = $head->next;
        while ($curr !== null && $curr->next !== null) {
            $values[] = $curr->val;
            $curr = $curr->next->next;
        }
        if ($curr !== null) $values[] = $curr->val;
        $i = 0;
        for ($curr = $head; $curr !== null; $curr = $curr->next) $curr->val = $values[$i++];
        return $head;
    }
}
*/

/*
Better Approach

class Solution {
    function oddEvenList($head) {
        if ($head === null) return $head;
        $odds = [];
        $evens = [];
        $index = 1;
        for ($curr = $head; $curr !== null; $curr = $curr->next, $index++) {
            if ($index % 2 == 1) $odds[] = $curr;
            else $evens[] = $curr;
        }
        $nodes = array_merge($odds, $evens);
        $total = count($nodes);
        for ($i = 0; $i < $total - 1; $i++) $nodes[$i]->next = $nodes[$i + 1];
        $nodes[$total - 1]->next = null;
        return $nodes[0];
    }
}
*/

class Solution {
    function oddEvenList($head) {
        if ($head === null || $head->next === null) return $head;
        $odd = $head;
        $even = $head->next;
        $evenHead = $even;
        while ($even !== null && $even->next !== null) {
            $odd->next = $even->next;
            $odd = $odd->next;
            $even->next = $odd->next;
            $even = $even->next;
        }
        $odd->next = $evenHead;
        return $head;
    }
}