/*
Brute Force

class Solution {
  ListNode? rotateRight(ListNode? head, int k) {
    if (head == null || head.next == null) return head;
    ListNode first = head;
    for (int move = 1; move <= k; move++) {
      ListNode prev = first;
      while (prev.next!.next != null) prev = prev.next!;
      ListNode last = prev.next!;
      prev.next = null;
      last.next = first;
      first = last;
    }
    return first;
  }
}
*/

/*
Better Approach

class Solution {
  ListNode? rotateRight(ListNode? head, int k) {
    if (head == null || head.next == null) return head;
    int n = 0;
    for (ListNode? curr = head; curr != null; curr = curr.next) n++;
    ListNode first = head;
    for (int move = 1; move <= k % n; move++) {
      ListNode prev = first;
      while (prev.next!.next != null) prev = prev.next!;
      ListNode last = prev.next!;
      prev.next = null;
      last.next = first;
      first = last;
    }
    return first;
  }
}
*/

class Solution {
  ListNode? rotateRight(ListNode? head, int k) {
    if (head == null || head.next == null) return head;
    int len = 1;
    ListNode tail = head;
    while (tail.next != null) {
      tail = tail.next!;
      len++;
    }
    k = k % len;
    if (k == 0) return head;
    tail.next = head;
    ListNode newTail = head;
    for (int i = 0; i < len - k - 1; i++) newTail = newTail.next!;
    ListNode? newHead = newTail.next;
    newTail.next = null;
    return newHead;
  }
}