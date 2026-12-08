/*
Brute Force

public class Solution {
    public ListNode OddEvenList(ListNode head) {
        if (head == null) return head;
        var values = new List<int>();
        ListNode curr = head;
        while (curr != null && curr.next != null) {
            values.Add(curr.val);
            curr = curr.next.next;
        }
        if (curr != null) values.Add(curr.val);
        curr = head.next;
        while (curr != null && curr.next != null) {
            values.Add(curr.val);
            curr = curr.next.next;
        }
        if (curr != null) values.Add(curr.val);
        int i = 0;
        for (curr = head; curr != null; curr = curr.next) curr.val = values[i++];
        return head;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode OddEvenList(ListNode head) {
        if (head == null) return head;
        var odds = new List<ListNode>();
        var evens = new List<ListNode>();
        int index = 1;
        for (ListNode curr = head; curr != null; curr = curr.next, index++) {
            if (index % 2 == 1) odds.Add(curr);
            else evens.Add(curr);
        }
        var nodes = new List<ListNode>(odds);
        nodes.AddRange(evens);
        int total = nodes.Count;
        for (int i = 0; i < total - 1; i++) nodes[i].next = nodes[i + 1];
        nodes[total - 1].next = null;
        return nodes[0];
    }
}
*/

public class Solution {
    public ListNode OddEvenList(ListNode head) {
        if (head == null || head.next == null) return head;
        ListNode odd = head, even = head.next, evenHead = even;
        while (even != null && even.next != null) {
            odd.next = even.next;
            odd = odd.next;
            even.next = odd.next;
            even = even.next;
        }
        odd.next = evenHead;
        return head;
    }
}