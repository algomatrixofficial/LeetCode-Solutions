/*
Brute Force

class Solution {
  ListNode? swapPairs(ListNode? head) {
    List<int> v = [];
    for (var p = head; p != null; p = p.next) v.add(p.val);
    for (int i = 0; i + 1 < v.length; i += 2) {
      int t = v[i];
      v[i] = v[i + 1];
      v[i + 1] = t;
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
  ListNode? swapPairs(ListNode? head) {
    if (head == null || head.next == null) return head;
    ListNode second = head.next!;
    head.next = swapPairs(second.next);
    second.next = head;
    return second;
  }
}
*/

class Solution {
  ListNode? swapPairs(ListNode? head) {
    ListNode dummy = ListNode(0, head);
    ListNode prev = dummy;
    while (prev.next != null && prev.next!.next != null) {
      ListNode a = prev.next!;
      ListNode b = a.next!;
      a.next = b.next;
      b.next = a;
      prev.next = b;
      prev = a;
    }
    return dummy.next;
  }
}
