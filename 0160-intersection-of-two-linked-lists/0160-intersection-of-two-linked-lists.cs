/*
Brute Force

public class Solution {
    public ListNode GetIntersectionNode(ListNode headA, ListNode headB) {
        var seen = new HashSet<ListNode>();
        for (ListNode a = headA; a != null; a = a.next) seen.Add(a);
        for (ListNode b = headB; b != null; b = b.next)
            if (seen.Contains(b)) return b;
        return null;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode GetIntersectionNode(ListNode headA, ListNode headB) {
        int lenA = Length(headA), lenB = Length(headB);
        ListNode a = headA, b = headB;
        while (lenA > lenB) { a = a.next; lenA--; }
        while (lenB > lenA) { b = b.next; lenB--; }
        while (a != b) {
            a = a.next;
            b = b.next;
        }
        return a;
    }

    private int Length(ListNode node) {
        int count = 0;
        for (; node != null; node = node.next) count++;
        return count;
    }
}
*/

public class Solution {
    public ListNode GetIntersectionNode(ListNode headA, ListNode headB) {
        ListNode a = headA, b = headB;
        while (a != b) {
            a = a == null ? headB : a.next;
            b = b == null ? headA : b.next;
        }
        return a;
    }
}