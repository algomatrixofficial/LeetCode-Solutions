/*
Brute Force

public class Solution {
    public ListNode RemoveNthFromEnd(ListNode head, int n) {
        int count = 0;
        for (ListNode curr = head; curr != null; curr = curr.next) count++;
        if (count == n) return head.next;
        ListNode node = head;
        for (int i = 0; i < count - n - 1; i++) node = node.next;
        node.next = node.next.next;
        return head;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode RemoveNthFromEnd(ListNode head, int n) {
        var nodes = new List<ListNode>();
        for (ListNode curr = head; curr != null; curr = curr.next) nodes.Add(curr);
        int index = nodes.Count - n;
        if (index == 0) return head.next;
        nodes[index - 1].next = nodes[index].next;
        return head;
    }
}
*/

public class Solution {
    public ListNode RemoveNthFromEnd(ListNode head, int n) {
        ListNode dummy = new ListNode(0, head);
        ListNode slow = dummy, fast = dummy;
        for (int i = 0; i < n; i++) fast = fast.next;
        while (fast.next != null) {
            slow = slow.next;
            fast = fast.next;
        }
        slow.next = slow.next.next;
        return dummy.next;
    }
}
