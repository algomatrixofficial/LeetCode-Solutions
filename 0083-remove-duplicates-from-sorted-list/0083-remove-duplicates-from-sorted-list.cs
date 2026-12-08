/*
Brute Force

public class Solution {
    public ListNode DeleteDuplicates(ListNode head) {
        if (head == null) return null;
        var vals = new List<int> { head.val };
        for (ListNode curr = head.next; curr != null; curr = curr.next)
            if (curr.val != vals[vals.Count - 1]) vals.Add(curr.val);
        ListNode dummy = new ListNode(0);
        ListNode tail = dummy;
        foreach (int val in vals) {
            tail.next = new ListNode(val);
            tail = tail.next;
        }
        return dummy.next;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode DeleteDuplicates(ListNode head) {
        if (head == null || head.next == null) return head;
        head.next = DeleteDuplicates(head.next);
        if (head.val == head.next.val) head.next = head.next.next;
        return head;
    }
}
*/

public class Solution {
    public ListNode DeleteDuplicates(ListNode head) {
        ListNode curr = head;
        while (curr != null && curr.next != null) {
            if (curr.val == curr.next.val) curr.next = curr.next.next;
            else curr = curr.next;
        }
        return head;
    }
}