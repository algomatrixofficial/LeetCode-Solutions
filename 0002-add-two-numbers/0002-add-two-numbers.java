/**
 * Definition for singly-linked list.
 * public class ListNode {
 *     int val;
 *     ListNode next;
 *     ListNode() {}
 *     ListNode(int val) { this.val = val; }
 *     ListNode(int val, ListNode next) { this.val = val; this.next = next; }
 * }
 */

/*
Brute Force

class Solution {
    public ListNode addTwoNumbers(ListNode l1, ListNode l2) {
        java.util.List<Integer> a = new java.util.ArrayList<>();
        java.util.List<Integer> b = new java.util.ArrayList<>();
        for (ListNode p = l1; p != null; p = p.next) a.add(p.val);
        for (ListNode p = l2; p != null; p = p.next) b.add(p.val);
        java.util.List<Integer> sum = new java.util.ArrayList<>();
        int carry = 0;
        for (int i = 0; i < Math.max(a.size(), b.size()); i++) {
            int s = carry;
            if (i < a.size()) s += a.get(i);
            if (i < b.size()) s += b.get(i);
            sum.add(s % 10);
            carry = s / 10;
        }
        if (carry > 0) sum.add(carry);
        ListNode dummy = new ListNode(0), cur = dummy;
        for (int d : sum) {
            cur.next = new ListNode(d);
            cur = cur.next;
        }
        return dummy.next;
    }
}
*/

/*
Better Approach

class Solution {
    public ListNode addTwoNumbers(ListNode l1, ListNode l2) {
        return add(l1, l2, 0);
    }

    private ListNode add(ListNode a, ListNode b, int carry) {
        if (a == null && b == null && carry == 0) return null;
        int s = carry;
        if (a != null) s += a.val;
        if (b != null) s += b.val;
        ListNode node = new ListNode(s % 10);
        node.next = add(a == null ? null : a.next, b == null ? null : b.next, s / 10);
        return node;
    }
}
*/

class Solution {
    public ListNode addTwoNumbers(ListNode l1, ListNode l2) {
        ListNode dummy = new ListNode(0);
        ListNode cur = dummy;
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
