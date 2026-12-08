/*
Brute Force

public class Solution {
    public ListNode RotateRight(ListNode head, int k) {
        if (head == null || head.next == null) return head;
        for (int move = 1; move <= k; move++) {
            ListNode prev = head;
            while (prev.next.next != null) prev = prev.next;
            ListNode last = prev.next;
            prev.next = null;
            last.next = head;
            head = last;
        }
        return head;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode RotateRight(ListNode head, int k) {
        if (head == null || head.next == null) return head;
        int n = 0;
        for (ListNode curr = head; curr != null; curr = curr.next) n++;
        k = k % n;
        for (int move = 1; move <= k; move++) {
            ListNode prev = head;
            while (prev.next.next != null) prev = prev.next;
            ListNode last = prev.next;
            prev.next = null;
            last.next = head;
            head = last;
        }
        return head;
    }
}
*/

public class Solution {
    public ListNode RotateRight(ListNode head, int k) {
        if (head == null || head.next == null) return head;
        int len = 1;
        ListNode tail = head;
        while (tail.next != null) {
            tail = tail.next;
            len++;
        }
        k = k % len;
        if (k == 0) return head;
        tail.next = head;
        ListNode newTail = head;
        for (int i = 0; i < len - k - 1; i++) newTail = newTail.next;
        head = newTail.next;
        newTail.next = null;
        return head;
    }
}