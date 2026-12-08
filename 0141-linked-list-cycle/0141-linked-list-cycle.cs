/*
Brute Force

public class Solution {
    public bool HasCycle(ListNode head) {
        for (ListNode curr = head; curr != null; curr = curr.next) {
            ListNode check = head;
            while (true) {
                if (curr.next == check) return true;
                if (check == curr) break;
                check = check.next;
            }
        }
        return false;
    }
}
*/

/*
Better Approach

public class Solution {
    public bool HasCycle(ListNode head) {
        var visited = new HashSet<ListNode>();
        for (ListNode curr = head; curr != null; curr = curr.next) {
            if (!visited.Add(curr)) return true;
        }
        return false;
    }
}
*/

public class Solution {
    public bool HasCycle(ListNode head) {
        ListNode slow = head, fast = head;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
            if (slow == fast) return true;
        }
        return false;
    }
}