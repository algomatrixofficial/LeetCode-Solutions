/*
Brute Force

public class Solution {
    public ListNode ReverseList(ListNode head) {
        var v = new List<int>();
        for (var p = head; p != null; p = p.next) v.Add(p.val);
        var q = head;
        for (int i = v.Count - 1; i >= 0; i--) {
            q.val = v[i];
            q = q.next;
        }
        return head;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode ReverseList(ListNode head) {
        if (head == null || head.next == null) return head;
        var rest = ReverseList(head.next);
        head.next.next = head;
        head.next = null;
        return rest;
    }
}
*/

public class Solution {
    public ListNode ReverseList(ListNode head) {
        ListNode prev = null;
        while (head != null) {
            var nxt = head.next;
            head.next = prev;
            prev = head;
            head = nxt;
        }
        return prev;
    }
}
