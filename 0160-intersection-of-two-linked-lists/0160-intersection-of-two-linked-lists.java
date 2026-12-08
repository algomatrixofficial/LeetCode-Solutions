/*
Brute Force

public class Solution {
    public ListNode getIntersectionNode(ListNode headA, ListNode headB) {
        Set<ListNode> seen = new HashSet<>();
        for (ListNode a = headA; a != null; a = a.next) seen.add(a);
        for (ListNode b = headB; b != null; b = b.next)
            if (seen.contains(b)) return b;
        return null;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode getIntersectionNode(ListNode headA, ListNode headB) {
        int lenA = length(headA), lenB = length(headB);
        ListNode a = headA, b = headB;
        while (lenA > lenB) { a = a.next; lenA--; }
        while (lenB > lenA) { b = b.next; lenB--; }
        while (a != b) {
            a = a.next;
            b = b.next;
        }
        return a;
    }

    private int length(ListNode node) {
        int count = 0;
        for (; node != null; node = node.next) count++;
        return count;
    }
}
*/

public class Solution {
    public ListNode getIntersectionNode(ListNode headA, ListNode headB) {
        ListNode a = headA, b = headB;
        while (a != b) {
            a = a == null ? headB : a.next;
            b = b == null ? headA : b.next;
        }
        return a;
    }
}