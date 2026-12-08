/*
Brute Force

class Solution {
  ListNode? deleteMiddle(ListNode? head) {
    if (head!.next == null) return null;
    List<ListNode> nodes = [];
    for (ListNode? curr = head; curr != null; curr = curr.next) nodes.add(curr);
    int mid = nodes.length ~/ 2;
    nodes[mid - 1].next = nodes[mid].next;
    return head;
  }
}
*/

/*
Better Approach

class Solution {
  ListNode? deleteMiddle(ListNode? head) {
    if (head!.next == null) return null;
    int n = 0;
    for (ListNode? curr = head; curr != null; curr = curr.next) n++;
    ListNode curr = head;
    for (int i = 0; i < n ~/ 2 - 1; i++) curr = curr.next!;
    curr.next = curr.next!.next;
    return head;
  }
}
*/

class Solution {
  ListNode? deleteMiddle(ListNode? head) {
    if (head!.next == null) return null;
    ListNode slow = head;
    ListNode? fast = head.next!.next;
    while (fast != null && fast.next != null) {
      slow = slow.next!;
      fast = fast.next!.next;
    }
    slow.next = slow.next!.next;
    return head;
  }
}