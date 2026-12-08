/*
Brute Force

class Solution {
  ListNode? sortList(ListNode? head) {
    ListNode dummy = ListNode(0);
    ListNode? curr = head;
    while (curr != null) {
      ListNode? next = curr.next;
      ListNode prev = dummy;
      while (prev.next != null && prev.next!.val < curr.val) prev = prev.next!;
      curr.next = prev.next;
      prev.next = curr;
      curr = next;
    }
    return dummy.next;
  }
}
*/

/*
Better Approach

class Solution {
  ListNode? sortList(ListNode? head) {
    List<int> values = [];
    for (ListNode? curr = head; curr != null; curr = curr.next) values.add(curr.val);
    values.sort();
    int i = 0;
    for (ListNode? curr = head; curr != null; curr = curr.next) curr.val = values[i++];
    return head;
  }
}
*/

class Solution {
  ListNode? sortList(ListNode? head) {
    if (head == null || head.next == null) return head;
    ListNode middle = findMiddle(head);
    ListNode? right = middle.next;
    middle.next = null;
    ListNode? left = sortList(head);
    right = sortList(right);
    return merge(left, right);
  }

  ListNode findMiddle(ListNode head) {
    ListNode slow = head;
    ListNode? fast = head.next;
    while (fast != null && fast.next != null) {
      slow = slow.next!;
      fast = fast.next!.next;
    }
    return slow;
  }

  ListNode? merge(ListNode? left, ListNode? right) {
    ListNode dummy = ListNode(0);
    ListNode tail = dummy;
    while (left != null && right != null) {
      if (left.val <= right.val) {
        tail.next = left;
        left = left.next;
      } else {
        tail.next = right;
        right = right.next;
      }
      tail = tail.next!;
    }
    tail.next = left ?? right;
    return dummy.next;
  }
}