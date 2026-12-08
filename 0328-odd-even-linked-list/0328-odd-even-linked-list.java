/*
Brute Force

class Solution {
    public ListNode oddEvenList(ListNode head) {
        if (head == null) return head;
        List<Integer> values = new ArrayList<>();
        ListNode curr = head;
        while (curr != null && curr.next != null) {
            values.add(curr.val);
            curr = curr.next.next;
        }
        if (curr != null) values.add(curr.val);
        curr = head.next;
        while (curr != null && curr.next != null) {
            values.add(curr.val);
            curr = curr.next.next;
        }
        if (curr != null) values.add(curr.val);
        int i = 0;
        for (curr = head; curr != null; curr = curr.next) curr.val = values.get(i++);
        return head;
    }
}
*/

/*
Better Approach

class Solution {
    public ListNode oddEvenList(ListNode head) {
        if (head == null) return head;
        List<ListNode> odds = new ArrayList<>(), evens = new ArrayList<>();
        int index = 1;
        for (ListNode curr = head; curr != null; curr = curr.next, index++) {
            if (index % 2 == 1) odds.add(curr);
            else evens.add(curr);
        }
        List<ListNode> nodes = new ArrayList<>(odds);
        nodes.addAll(evens);
        int total = nodes.size();
        for (int i = 0; i < total - 1; i++) nodes.get(i).next = nodes.get(i + 1);
        nodes.get(total - 1).next = null;
        return nodes.get(0);
    }
}
*/

class Solution {
    public ListNode oddEvenList(ListNode head) {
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