/*
Brute Force

class Solution {
  ListNode? removeElements(ListNode? head, int val) {
    List<int> v = [];
    for (var p = head; p != null; p = p.next) {
      if (p.val != val) v.add(p.val);
    }
    ListNode dummy = ListNode(0);
    ListNode cur = dummy;
    for (int x in v) {
      cur.next = ListNode(x);
      cur = cur.next!;
    }
    return dummy.next;
  }
}
*/

/*
Better Approach

class Solution {
  ListNode? removeElements(ListNode? head, int val) {
    if (head == null) return null;
    head.next = removeElements(head.next, val);
    return head.val == val ? head.next : head;
  }
}
*/

class Solution {
  ListNode? removeElements(ListNode? head, int val) {
    ListNode dummy = ListNode(0, head);
    ListNode cur = dummy;
    while (cur.next != null) {
      if (cur.next!.val == val) {
        cur.next = cur.next!.next;
      } else {
        cur = cur.next!;
      }
    }
    return dummy.next;
  }
}
