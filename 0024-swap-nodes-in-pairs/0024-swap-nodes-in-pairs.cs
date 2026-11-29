/*
Brute Force

public class Solution {
    public ListNode SwapPairs(ListNode head) {
        var v = new List<int>();
        for (var p = head; p != null; p = p.next) v.Add(p.val);
        for (int i = 0; i + 1 < v.Count; i += 2) (v[i], v[i + 1]) = (v[i + 1], v[i]);
        var q = head;
        foreach (int x in v) {
            q.val = x;
            q = q.next;
        }
        return head;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode SwapPairs(ListNode head) {
        if (head == null || head.next == null) return head;
        var second = head.next;
        head.next = SwapPairs(second.next);
        second.next = head;
        return second;
    }
}
*/

public class Solution {
    public ListNode SwapPairs(ListNode head) {
        var dummy = new ListNode(0, head);
        var prev = dummy;
        while (prev.next != null && prev.next.next != null) {
            var a = prev.next;
            var b = a.next;
            a.next = b.next;
            b.next = a;
            prev.next = b;
            prev = a;
        }
        return dummy.next;
    }
}
