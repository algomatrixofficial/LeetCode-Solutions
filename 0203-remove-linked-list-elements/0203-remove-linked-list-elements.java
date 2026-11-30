/*
Brute Force

class Solution {
    public ListNode removeElements(ListNode head, int val) {
        List<Integer> v = new ArrayList<>();
        for (ListNode p = head; p != null; p = p.next)
            if (p.val != val) v.add(p.val);
        ListNode dummy = new ListNode(0), cur = dummy;
        for (int x : v) {
            cur.next = new ListNode(x);
            cur = cur.next;
        }
        return dummy.next;
    }
}
*/

/*
Better Approach

class Solution {
    public ListNode removeElements(ListNode head, int val) {
        if (head == null) return null;
        head.next = removeElements(head.next, val);
        return head.val == val ? head.next : head;
    }
}
*/

class Solution {
    public ListNode removeElements(ListNode head, int val) {
        ListNode dummy = new ListNode(0, head);
        ListNode cur = dummy;
        while (cur.next != null) {
            if (cur.next.val == val) cur.next = cur.next.next;
            else cur = cur.next;
        }
        return dummy.next;
    }
}
