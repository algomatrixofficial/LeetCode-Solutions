/*
Brute Force

public class Solution {
    public ListNode AddTwoNumbers(ListNode l1, ListNode l2) {
        var a = new List<int>();
        var b = new List<int>();
        for (var p = l1; p != null; p = p.next) a.Add(p.val);
        for (var p = l2; p != null; p = p.next) b.Add(p.val);
        var sum = new List<int>();
        int carry = 0;
        for (int i = 0; i < Math.Max(a.Count, b.Count); i++) {
            int s = carry;
            if (i < a.Count) s += a[i];
            if (i < b.Count) s += b[i];
            sum.Add(s % 10);
            carry = s / 10;
        }
        if (carry > 0) sum.Add(carry);
        var dummy = new ListNode(0);
        var cur = dummy;
        foreach (int d in sum) {
            cur.next = new ListNode(d);
            cur = cur.next;
        }
        return dummy.next;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode AddTwoNumbers(ListNode l1, ListNode l2) {
        return Add(l1, l2, 0);
    }

    ListNode Add(ListNode a, ListNode b, int carry) {
        if (a == null && b == null && carry == 0) return null;
        int s = carry + (a?.val ?? 0) + (b?.val ?? 0);
        var node = new ListNode(s % 10);
        node.next = Add(a?.next, b?.next, s / 10);
        return node;
    }
}
*/

public class Solution {
    public ListNode AddTwoNumbers(ListNode l1, ListNode l2) {
        var dummy = new ListNode(0);
        var cur = dummy;
        int carry = 0;
        while (l1 != null || l2 != null || carry != 0) {
            int s = carry;
            if (l1 != null) {
                s += l1.val;
                l1 = l1.next;
            }
            if (l2 != null) {
                s += l2.val;
                l2 = l2.next;
            }
            cur.next = new ListNode(s % 10);
            cur = cur.next;
            carry = s / 10;
        }
        return dummy.next;
    }
}
