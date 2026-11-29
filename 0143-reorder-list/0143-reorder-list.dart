/*
Brute Force

class Solution {
  void reorderList(ListNode? head) {
    ListNode? cur = head;
    while (cur != null && cur.next != null && cur.next!.next != null) {
      ListNode prev = cur;
      while (prev.next!.next != null) prev = prev.next!;
      ListNode last = prev.next!;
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

class Solution {
  void reorderList(ListNode? head) {
    List<ListNode> nodes = [];
    for (var p = head; p != null; p = p.next) nodes.add(p);
    int i = 0, j = nodes.length - 1;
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

class Solution {
  void reorderList(ListNode? head) {
    if (head == null) return;
    ListNode slow = head, fast = head;
    while (fast.next != null && fast.next!.next != null) {
      slow = slow.next!;
      fast = fast.next!.next!;
    }
    ListNode? prev;
    ListNode? cur = slow.next;
    slow.next = null;
    while (cur != null) {
      ListNode? nxt = cur.next;
      cur.next = prev;
      prev = cur;
      cur = nxt;
    }
    ListNode? first = head;
    ListNode? second = prev;
    while (second != null) {
      ListNode? a = first!.next;
      ListNode? b = second.next;
      first.next = second;
      second.next = a;
      first = a;
      second = b;
    }
  }
}
