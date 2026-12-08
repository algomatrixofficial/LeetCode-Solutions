/*
Brute Force

public class Solution {
    public ListNode SortList(ListNode head) {
        ListNode dummy = new ListNode(0);
        ListNode curr = head;
        while (curr != null) {
            ListNode next = curr.next;
            ListNode prev = dummy;
            while (prev.next != null && prev.next.val < curr.val) prev = prev.next;
            curr.next = prev.next;
            prev.next = curr;
            curr = next;
        }
        return dummy.next;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode SortList(ListNode head) {
        var values = new List<int>();
        for (ListNode curr = head; curr != null; curr = curr.next) values.Add(curr.val);
        values.Sort();
        int i = 0;
        for (ListNode curr = head; curr != null; curr = curr.next) curr.val = values[i++];
        return head;
    }
}
*/

public class Solution {
    public ListNode SortList(ListNode head) {
        if (head == null || head.next == null) return head;
        ListNode middle = FindMiddle(head);
        ListNode right = middle.next;
        middle.next = null;
        ListNode left = SortList(head);
        right = SortList(right);
        return Merge(left, right);
    }

    private ListNode FindMiddle(ListNode head) {
        ListNode slow = head, fast = head.next;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
        }
        return slow;
    }

    private ListNode Merge(ListNode left, ListNode right) {
        ListNode dummy = new ListNode(0);
        ListNode tail = dummy;
        while (left != null && right != null) {
            if (left.val <= right.val) {
                tail.next = left;
                left = left.next;
            } else {
                tail.next = right;
                right = right.next;
            }
            tail = tail.next;
        }
        tail.next = left ?? right;
        return dummy.next;
    }
}