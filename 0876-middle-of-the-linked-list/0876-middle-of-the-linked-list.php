/*
Brute Force

class Solution {
    function middleNode($head) {
        $nodes = [];
        for ($curr = $head; $curr !== null; $curr = $curr->next) $nodes[] = $curr;
        return $nodes[intdiv(count($nodes), 2)];
    }
}
*/

/*
Better Approach

class Solution {
    function middleNode($head) {
        $n = 0;
        for ($curr = $head; $curr !== null; $curr = $curr->next) $n++;
        $curr = $head;
        for ($i = 0; $i < intdiv($n, 2); $i++) $curr = $curr->next;
        return $curr;
    }
}
*/

class Solution {
    function middleNode($head) {
        $slow = $head;
        $fast = $head;
        while ($fast !== null && $fast->next !== null) {
            $slow = $slow->next;
            $fast = $fast->next->next;
        }
        return $slow;
    }
}