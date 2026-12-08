/*
Brute Force

public class Solution {
    public ListNode DeleteMiddle(ListNode head) {
        if (head.next == null) return null;
        var nodes = new List<ListNode>();
        for (ListNode curr = head; curr != null; curr = curr.next) nodes.Add(curr);
        int mid = nodes.Count / 2;
        nodes[mid - 1].next = nodes[mid].next;
        return head;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode DeleteMiddle(ListNode head) {
        if (head.next == null) return null;
        int n = 0;
        for (ListNode curr = head; curr != null; curr = curr.next) n++;
        ListNode node = head;
        for (int i = 0; i < n / 2 - 1; i++) node = node.next;
        node.next = node.next.next;
        return head;
    }
}
*/

public class Solution {
    public ListNode DeleteMiddle(ListNode head) {
        if (head.next == null) return null;
        ListNode slow = head, fast = head.next.next;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
        }
        slow.next = slow.next.next;
        return head;
    }
}