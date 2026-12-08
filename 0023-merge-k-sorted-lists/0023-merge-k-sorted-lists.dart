/*
Brute Force

class Solution {
  ListNode? mergeKLists(List<ListNode?> lists) {
    List<int> values = [];
    for (ListNode? head in lists)
      for (ListNode? curr = head; curr != null; curr = curr.next) values.add(curr.val);
    values.sort();
    ListNode dummy = ListNode(0);
    ListNode tail = dummy;
    for (int val in values) {
      tail.next = ListNode(val);
      tail = tail.next!;
    }
    return dummy.next;
  }
}
*/

/*
Better Approach

class Solution {
  ListNode? mergeKLists(List<ListNode?> lists) {
    ListNode? result = null;
    for (ListNode? head in lists) result = mergeTwo(result, head);
    return result;
  }

  ListNode? mergeTwo(ListNode? first, ListNode? second) {
    ListNode dummy = ListNode(0);
    ListNode tail = dummy;
    while (first != null && second != null) {
      if (first.val <= second.val) {
        tail.next = first;
        first = first.next;
      } else {
        tail.next = second;
        second = second.next;
      }
      tail = tail.next!;
    }
    tail.next = first ?? second;
    return dummy.next;
  }
}
*/

import 'package:collection/collection.dart';

class Solution {
  ListNode? mergeKLists(List<ListNode?> lists) {
    final heap = PriorityQueue<ListNode>((a, b) => a.val.compareTo(b.val));
    for (ListNode? head in lists) {
      if (head != null) heap.add(head);
    }
    ListNode dummy = ListNode(0);
    ListNode tail = dummy;
    while (heap.isNotEmpty) {
      ListNode smallest = heap.removeFirst();
      tail.next = smallest;
      tail = smallest;
      if (smallest.next != null) heap.add(smallest.next!);
    }
    return dummy.next;
  }
}