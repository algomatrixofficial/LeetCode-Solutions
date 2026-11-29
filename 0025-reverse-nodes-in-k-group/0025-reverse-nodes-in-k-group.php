/*
Brute Force

class Solution {
    function reverseKGroup($head, $k) {
        $v = [];
        for ($p = $head; $p !== null; $p = $p->next) $v[] = $p->val;
        for ($i = 0; $i + $k <= count($v); $i += $k) {
            $part = array_reverse(array_slice($v, $i, $k));
            for ($j = 0; $j < $k; $j++) $v[$i + $j] = $part[$j];
        }
        $p = $head;
        foreach ($v as $x) {
            $p->val = $x;
            $p = $p->next;
        }
        return $head;
    }
}
*/

/*
Better Approach

class Solution {
    function reverseKGroup($head, $k) {
        $p = $head;
        for ($i = 0; $i < $k; $i++) {
            if ($p === null) return $head;
            $p = $p->next;
        }
        $prev = $this->reverseKGroup($p, $k);
        $cur = $head;
        for ($i = 0; $i < $k; $i++) {
            $nxt = $cur->next;
            $cur->next = $prev;
            $prev = $cur;
            $cur = $nxt;
        }
        return $prev;
    }
}
*/

class Solution {
    function reverseKGroup($head, $k) {
        $dummy = new ListNode(0);
        $dummy->next = $head;
        $groupPrev = $dummy;
        while (true) {
            $kth = $groupPrev;
            for ($i = 0; $i < $k && $kth !== null; $i++) $kth = $kth->next;
            if ($kth === null) break;
            $groupNext = $kth->next;
            $prev = $groupNext;
            $cur = $groupPrev->next;
            while ($cur !== $groupNext) {
                $nxt = $cur->next;
                $cur->next = $prev;
                $prev = $cur;
                $cur = $nxt;
            }
            $first = $groupPrev->next;
            $groupPrev->next = $kth;
            $groupPrev = $first;
        }
        return $dummy->next;
    }
}
