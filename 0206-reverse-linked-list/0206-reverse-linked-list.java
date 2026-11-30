/*
Brute Force

class Solution {
    public ListNode reverseList(ListNode head) {
        List<Integer> v = new ArrayList<>();
        for (ListNode p = head; p != null; p = p.next) v.add(p.val);
        ListNode p = head;
        for (int i = v.size() - 1; i >= 0; i--) {
            p.val = v.get(i);
            p = p.next;
        }
        return head;
    }
}
*/

/*
Better Approach

class Solution {
    public ListNode reverseList(ListNode head) {
        if (head == null || head.next == null) return head;
        ListNode rest = reverseList(head.next);
        head.next.next = head;
        head.next = null;
        return rest;
    }
}
*/

class Solution {
    public ListNode reverseList(ListNode head) {
        ListNode prev = null;
        while (head != null) {
            ListNode nxt = head.next;
            head.next = prev;
            prev = head;
            head = nxt;
        }
        return prev;
    }
}
