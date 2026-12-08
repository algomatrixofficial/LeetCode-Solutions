/*
Brute Force

public class Solution {
    public ListNode detectCycle(ListNode head) {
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
    public ListNode detectCycle(ListNode head) {
        Set<ListNode> visited = new HashSet<>();
        for (ListNode curr = head; curr != null; curr = curr.next) {
            if (visited.contains(curr)) return curr;
            visited.add(curr);
        }
        return null;
    }
}
*/

public class Solution {
    public ListNode detectCycle(ListNode head) {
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