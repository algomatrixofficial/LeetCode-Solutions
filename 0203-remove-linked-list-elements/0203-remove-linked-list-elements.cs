/*
Brute Force

public class Solution {
    public ListNode RemoveElements(ListNode head, int val) {
        var v = new List<int>();
        for (var p = head; p != null; p = p.next)
            if (p.val != val) v.Add(p.val);
        var dummy = new ListNode(0);
        var cur = dummy;
        foreach (int x in v) {
            cur.next = new ListNode(x);
            cur = cur.next;
        }
        return dummy.next;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode RemoveElements(ListNode head, int val) {
        if (head == null) return null;
        head.next = RemoveElements(head.next, val);
        return head.val == val ? head.next : head;
    }
}
*/

public class Solution {
    public ListNode RemoveElements(ListNode head, int val) {
        var dummy = new ListNode(0, head);
        var cur = dummy;
        while (cur.next != null) {
            if (cur.next.val == val) cur.next = cur.next.next;
            else cur = cur.next;
        }
        return dummy.next;
    }
}
