/*
Brute Force

class Solution {
    function detectCycle($head) {
        for ($curr = $head; $curr !== null; $curr = $curr->next) {
            $check = $head;
            while (true) {
                if ($curr->next === $check) return $check;
                if ($check === $curr) break;
                $check = $check->next;
            }
        }
        return null;
    }
}
*/

/*
Better Approach

class Solution {
    function detectCycle($head) {
        $visited = new SplObjectStorage();
        for ($curr = $head; $curr !== null; $curr = $curr->next) {
            if ($visited->contains($curr)) return $curr;
            $visited->attach($curr);
        }
        return null;
    }
}
*/

class Solution {
    function detectCycle($head) {
        $slow = $head;
        $fast = $head;
        while ($fast !== null && $fast->next !== null) {
            $slow = $slow->next;
            $fast = $fast->next->next;
            if ($slow === $fast) {
                $slow = $head;
                while ($slow !== $fast) {
                    $slow = $slow->next;
                    $fast = $fast->next;
                }
                return $slow;
            }
        }
        return null;
    }
}