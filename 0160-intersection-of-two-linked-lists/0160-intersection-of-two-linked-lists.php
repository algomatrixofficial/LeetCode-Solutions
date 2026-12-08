/*
Brute Force

class Solution {
    function getIntersectionNode($headA, $headB) {
        $seen = new SplObjectStorage();
        for ($a = $headA; $a !== null; $a = $a->next) $seen->attach($a);
        for ($b = $headB; $b !== null; $b = $b->next)
            if ($seen->contains($b)) return $b;
        return null;
    }
}
*/

/*
Better Approach

class Solution {
    function getIntersectionNode($headA, $headB) {
        $lenA = $this->length($headA);
        $lenB = $this->length($headB);
        $a = $headA;
        $b = $headB;
        while ($lenA > $lenB) { $a = $a->next; $lenA--; }
        while ($lenB > $lenA) { $b = $b->next; $lenB--; }
        while ($a !== $b) {
            $a = $a->next;
            $b = $b->next;
        }
        return $a;
    }

    function length($node) {
        $count = 0;
        for (; $node !== null; $node = $node->next) $count++;
        return $count;
    }
}
*/

class Solution {
    function getIntersectionNode($headA, $headB) {
        $a = $headA;
        $b = $headB;
        while ($a !== $b) {
            $a = $a === null ? $headB : $a->next;
            $b = $b === null ? $headA : $b->next;
        }
        return $a;
    }
}