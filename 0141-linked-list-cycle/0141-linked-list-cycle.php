/*
Brute Force

class Solution {
    function hasCycle($head) {
        for ($curr = $head; $curr !== null; $curr = $curr->next) {
            $check = $head;
            while (true) {
                if ($curr->next === $check) return true;
                if ($check === $curr) break;
                $check = $check->next;
            }
        }
        return false;
    }
}
*/

/*
Better Approach

class Solution {
    function hasCycle($head) {
        $visited = new SplObjectStorage();
        for ($curr = $head; $curr !== null; $curr = $curr->next) {
            if ($visited->contains($curr)) return true;
            $visited->attach($curr);
        }
        return false;
    }
}
*/

class Solution {
    function hasCycle($head) {
        $slow = $head;
        $fast = $head;
        while ($fast !== null && $fast->next !== null) {
            $slow = $slow->next;
            $fast = $fast->next->next;
            if ($slow === $fast) return true;
        }
        return false;
    }
}