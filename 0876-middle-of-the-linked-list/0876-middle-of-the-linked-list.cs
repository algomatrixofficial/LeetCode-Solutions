/*
Brute Force

public class Solution {
    public ListNode MiddleNode(ListNode head) {
        var nodes = new List<ListNode>();
        for (ListNode curr = head; curr != null; curr = curr.next) nodes.Add(curr);
        return nodes[nodes.Count / 2];
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode MiddleNode(ListNode head) {
        int n = 0;
        for (ListNode curr = head; curr != null; curr = curr.next) n++;
        ListNode node = head;
        for (int i = 0; i < n / 2; i++) node = node.next;
        return node;
    }
}
*/

public class Solution {
    public ListNode MiddleNode(ListNode head) {
        ListNode slow = head, fast = head;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
        }
        return slow;
    }
}