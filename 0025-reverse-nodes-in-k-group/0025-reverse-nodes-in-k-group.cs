/*
Brute Force

public class Solution {
    public ListNode ReverseKGroup(ListNode head, int k) {
        var v = new List<int>();
        for (var p = head; p != null; p = p.next) v.Add(p.val);
        for (int i = 0; i + k <= v.Count; i += k) v.Reverse(i, k);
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
    public ListNode ReverseKGroup(ListNode head, int k) {
        var p = head;
        for (int i = 0; i < k; i++) {
            if (p == null) return head;
            p = p.next;
        }
        var prev = ReverseKGroup(p, k);
        var cur = head;
        for (int i = 0; i < k; i++) {
            var nxt = cur.next;
            cur.next = prev;
            prev = cur;
            cur = nxt;
        }
        return prev;
    }
}
*/

public class Solution {
    public ListNode ReverseKGroup(ListNode head, int k) {
        var dummy = new ListNode(0, head);
        var groupPrev = dummy;
        while (true) {
            var kth = groupPrev;
            for (int i = 0; i < k && kth != null; i++) kth = kth.next;
            if (kth == null) break;
            var groupNext = kth.next;
            var prev = groupNext;
            var cur = groupPrev.next;
            while (cur != groupNext) {
                var nxt = cur.next;
                cur.next = prev;
                prev = cur;
                cur = nxt;
            }
            var first = groupPrev.next;
            groupPrev.next = kth;
            groupPrev = first;
        }
        return dummy.next;
    }
}
