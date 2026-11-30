/*
Brute Force

class Solution {
  ListNode? reverseList(ListNode? head) {
    List<int> v = [];
    for (var p = head; p != null; p = p.next) v.add(p.val);
    var p = head;
    for (int i = v.length - 1; i >= 0; i--) {
      p!.val = v[i];
      p = p.next;
    }
    return head;
  }
}
*/

/*
Better Approach

class Solution {
  ListNode? reverseList(ListNode? head) {
    if (head == null || head.next == null) return head;
    ListNode? rest = reverseList(head.next);
    head.next!.next = head;
    head.next = null;
    return rest;
  }
}
*/

class Solution {
  ListNode? reverseList(ListNode? head) {
    ListNode? prev;
    while (head != null) {
      ListNode? nxt = head.next;
      head.next = prev;
      prev = head;
      head = nxt;
    }
    return prev;
  }
}
