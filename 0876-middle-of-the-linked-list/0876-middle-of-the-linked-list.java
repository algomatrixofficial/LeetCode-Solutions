/*
Brute Force

class Solution {
    public ListNode middleNode(ListNode head) {
        List<ListNode> nodes = new ArrayList<>();
        for (ListNode curr = head; curr != null; curr = curr.next) nodes.add(curr);
        return nodes.get(nodes.size() / 2);
    }
}
*/

/*
Better Approach

class Solution {
    public ListNode middleNode(ListNode head) {
        int n = 0;
        for (ListNode curr = head; curr != null; curr = curr.next) n++;
        ListNode curr = head;
        for (int i = 0; i < n / 2; i++) curr = curr.next;
        return curr;
    }
}
*/

class Solution {
    public ListNode middleNode(ListNode head) {
        ListNode slow = head, fast = head;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
        }
        return slow;
    }
}