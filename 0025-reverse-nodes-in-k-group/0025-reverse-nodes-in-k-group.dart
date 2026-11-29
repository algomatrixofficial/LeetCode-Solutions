/*
Brute Force

class Solution {
  ListNode? reverseKGroup(ListNode? head, int k) {
    List<int> v = [];
    for (var p = head; p != null; p = p.next) v.add(p.val);
    for (int i = 0; i + k <= v.length; i += k) {
      List<int> part = v.sublist(i, i + k).reversed.toList();
      v.setRange(i, i + k, part);
    }
    var p = head;
    for (int x in v) {
      p!.val = x;
      p = p.next;
    }
    return head;
  }
}
*/

/*
Better Approach

class Solution {
  ListNode? reverseKGroup(ListNode? head, int k) {
    var p = head;
    for (int i = 0; i < k; i++) {
      if (p == null) return head;
      p = p.next;
    }
    ListNode? prev = reverseKGroup(p, k);
    ListNode? cur = head;
    for (int i = 0; i < k; i++) {
      ListNode? nxt = cur!.next;
      cur.next = prev;
      prev = cur;
      cur = nxt;
    }
    return prev;
  }
}
*/

class Solution {
  ListNode? reverseKGroup(ListNode? head, int k) {
    ListNode dummy = ListNode(0, head);
    ListNode groupPrev = dummy;
    while (true) {
      ListNode? kth = groupPrev;
      for (int i = 0; i < k && kth != null; i++) kth = kth.next;
      if (kth == null) break;
      ListNode? groupNext = kth.next;
      ListNode? prev = groupNext;
      ListNode? cur = groupPrev.next;
      while (cur != groupNext) {
        ListNode? nxt = cur!.next;
        cur.next = prev;
        prev = cur;
        cur = nxt;
      }
      ListNode first = groupPrev.next!;
      groupPrev.next = kth;
      groupPrev = first;
    }
    return dummy.next;
  }
}
