/*
Brute Force

public class Solution {
    public ListNode DetectCycle(ListNode head) {
        for (ListNode curr = head; curr != null; curr = curr.next) {
            ListNode check = head;
            while (true) {
                if (curr.next == check) return check;
                if (check == curr) break;
                check = check.next;
            }
        }
        return null;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode DetectCycle(ListNode head) {
        var visited = new HashSet<ListNode>();
        for (ListNode curr = head; curr != null; curr = curr.next) {
            if (!visited.Add(curr)) return curr;
        }
        return null;
    }
}
*/

public class Solution {
    public ListNode DetectCycle(ListNode head) {
        ListNode slow = head, fast = head;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
            if (slow == fast) {
                slow = head;
                while (slow != fast) {
                    slow = slow.next;
                    fast = fast.next;
                }
                return slow;
            }
        }
        return null;
    }
}