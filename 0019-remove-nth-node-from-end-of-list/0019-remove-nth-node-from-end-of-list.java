/*
Brute Force

class Solution {
    public ListNode removeNthFromEnd(ListNode head, int n) {
        int count = 0;
        for (ListNode curr = head; curr != null; curr = curr.next) count++;
        if (count == n) return head.next;
        ListNode curr = head;
        for (int i = 0; i < count - n - 1; i++) curr = curr.next;
        curr.next = curr.next.next;
        return head;
    }
}
*/

/*
Better Approach

class Solution {
    public ListNode removeNthFromEnd(ListNode head, int n) {
        List<ListNode> nodes = new ArrayList<>();
        for (ListNode curr = head; curr != null; curr = curr.next) nodes.add(curr);
        int index = nodes.size() - n;
        if (index == 0) return head.next;
        nodes.get(index - 1).next = nodes.get(index).next;
        return head;
    }
}
*/

class Solution {
    public ListNode removeNthFromEnd(ListNode head, int n) {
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
