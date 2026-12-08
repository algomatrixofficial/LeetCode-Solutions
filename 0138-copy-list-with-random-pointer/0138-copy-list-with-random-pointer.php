/*
Brute Force

class Solution {
    function copyRandomList($head) {
        if ($head === null) return null;
        $copyHead = new Node($head->val);
        $tail = $copyHead;
        for ($curr = $head->next; $curr !== null; $curr = $curr->next) {
            $tail->next = new Node($curr->val);
            $tail = $tail->next;
        }
        $copy = $copyHead;
        for ($curr = $head; $curr !== null; $curr = $curr->next, $copy = $copy->next) {
            if ($curr->random === null) continue;
            $index = 0;
            for ($walker = $head; $walker !== $curr->random; $walker = $walker->next) $index++;
            $target = $copyHead;
            for ($count = 1; $count <= $index; $count++) $target = $target->next;
            $copy->random = $target;
        }
        return $copyHead;
    }
}
*/

/*
Better Approach

class Solution {
    function copyRandomList($head) {
        $map = new SplObjectStorage();
        for ($curr = $head; $curr !== null; $curr = $curr->next) $map[$curr] = new Node($curr->val);
        for ($curr = $head; $curr !== null; $curr = $curr->next) {
            $map[$curr]->next = $curr->next === null ? null : $map[$curr->next];
            $map[$curr]->random = $curr->random === null ? null : $map[$curr->random];
        }
        return $head === null ? null : $map[$head];
    }
}
*/

class Solution {
    function copyRandomList($head) {
        if ($head === null) return null;
        for ($curr = $head; $curr !== null; ) {
            $copy = new Node($curr->val);
            $copy->next = $curr->next;
            $curr->next = $copy;
            $curr = $copy->next;
        }
        for ($curr = $head; $curr !== null; $curr = $curr->next->next)
            if ($curr->random !== null) $curr->next->random = $curr->random->next;
        $copyHead = $head->next;
        for ($curr = $head; $curr !== null; $curr = $curr->next) {
            $copy = $curr->next;
            $curr->next = $copy->next;
            if ($copy->next !== null) $copy->next = $copy->next->next;
        }
        return $copyHead;
    }
}