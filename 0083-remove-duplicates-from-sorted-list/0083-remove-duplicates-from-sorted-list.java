/*
Brute Force

class Solution {
    public ListNode deleteDuplicates(ListNode head) {
        if (head == null) return null;
        List<Integer> vals = new ArrayList<>();
        vals.add(head.val);
        for (ListNode curr = head.next; curr != null; curr = curr.next)
            if (curr.val != vals.get(vals.size() - 1)) vals.add(curr.val);
        ListNode dummy = new ListNode(0);
        ListNode tail = dummy;
        for (int val : vals) {
            tail.next = new ListNode(val);
            tail = tail.next;
        }
        return dummy.next;
    }
}
*/

/*
Better Approach

class Solution {
    public ListNode deleteDuplicates(ListNode head) {
        if (head == null || head.next == null) return head;
        head.next = deleteDuplicates(head.next);
        if (head.val == head.next.val) head.next = head.next.next;
        return head;
    }
}
*/

class Solution {
    public ListNode deleteDuplicates(ListNode head) {
        ListNode curr = head;
        while (curr != null && curr.next != null) {
            if (curr.val == curr.next.val) curr.next = curr.next.next;
            else curr = curr.next;
        }
        return head;
    }
}