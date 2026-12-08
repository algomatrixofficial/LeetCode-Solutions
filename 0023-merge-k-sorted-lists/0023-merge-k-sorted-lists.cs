/*
Brute Force

public class Solution {
    public ListNode MergeKLists(ListNode[] lists) {
        var values = new List<int>();
        foreach (ListNode head in lists)
            for (ListNode curr = head; curr != null; curr = curr.next) values.Add(curr.val);
        values.Sort();
        ListNode dummy = new ListNode(0);
        ListNode tail = dummy;
        foreach (int val in values) {
            tail.next = new ListNode(val);
            tail = tail.next;
        }
        return dummy.next;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode MergeKLists(ListNode[] lists) {
        ListNode result = null;
        foreach (ListNode head in lists) result = MergeTwo(result, head);
        return result;
    }

    private ListNode MergeTwo(ListNode first, ListNode second) {
        ListNode dummy = new ListNode(0);
        ListNode tail = dummy;
        while (first != null && second != null) {
            if (first.val <= second.val) {
                tail.next = first;
                first = first.next;
            } else {
                tail.next = second;
                second = second.next;
            }
            tail = tail.next;
        }
        tail.next = first ?? second;
        return dummy.next;
    }
}
*/

public class Solution {
    public ListNode MergeKLists(ListNode[] lists) {
        var heap = new PriorityQueue<ListNode, int>();
        foreach (ListNode head in lists)
            if (head != null) heap.Enqueue(head, head.val);
        ListNode dummy = new ListNode(0);
        ListNode tail = dummy;
        while (heap.Count > 0) {
            ListNode smallest = heap.Dequeue();
            tail.next = smallest;
            tail = tail.next;
            if (smallest.next != null) heap.Enqueue(smallest.next, smallest.next.val);
        }
        return dummy.next;
    }
}