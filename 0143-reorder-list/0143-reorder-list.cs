/*
Brute Force

public class Solution {
    public void ReorderList(ListNode head) {
        var cur = head;
        while (cur != null && cur.next != null && cur.next.next != null) {
            var prev = cur;
            while (prev.next.next != null) prev = prev.next;
            var last = prev.next;
            prev.next = null;
            last.next = cur.next;
            cur.next = last;
            cur = last.next;
        }
    }
}
*/

/*
Better Approach

public class Solution {
    public void ReorderList(ListNode head) {
        var nodes = new List<ListNode>();
        for (var p = head; p != null; p = p.next) nodes.Add(p);
        int i = 0, j = nodes.Count - 1;
        while (i < j) {
            nodes[i].next = nodes[j];
            i++;
            if (i == j) break;
            nodes[j].next = nodes[i];
            j--;
        }
        nodes[i].next = null;
    }
}
*/

public class Solution {
    public void ReorderList(ListNode head) {
        ListNode slow = head, fast = head;
        while (fast.next != null && fast.next.next != null) {
            slow = slow.next;
            fast = fast.next.next;
        }
        ListNode prev = null, cur = slow.next;
        slow.next = null;
        while (cur != null) {
            var nxt = cur.next;
            cur.next = prev;
            prev = cur;
            cur = nxt;
        }
        ListNode first = head, second = prev;
        while (second != null) {
            ListNode a = first.next, b = second.next;
            first.next = second;
            second.next = a;
            first = a;
            second = b;
        }
    }
}
