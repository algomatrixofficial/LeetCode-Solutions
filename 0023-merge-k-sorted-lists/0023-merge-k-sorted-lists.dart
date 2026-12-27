/*
Brute Force

class Solution {
  ListNode? mergeKLists(List<ListNode?> lists) {
    List<int> values = [];
    for (ListNode? head in lists) {
      for (ListNode? curr = head; curr != null; curr = curr.next) values.add(curr.val);
    }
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

  ListNode? mergeKLists(List<ListNode?> lists) {
    ListNode? result;
    for (ListNode? head in lists) result = mergeTwo(result, head);
    return result;
  }
}
*/

class Solution {
  ListNode? mergeKLists(List<ListNode?> lists) {
    List<ListNode> heap = [];
    void push(ListNode node) {
      heap.add(node);
      int i = heap.length - 1;
      while (i > 0) {
        int p = (i - 1) ~/ 2;
        if (heap[p].val <= heap[i].val) break;
        ListNode t = heap[p];
        heap[p] = heap[i];
        heap[i] = t;
        i = p;
      }
    }
    ListNode pop() {
      ListNode top = heap[0];
      ListNode last = heap.removeLast();
      if (heap.isNotEmpty) {
        heap[0] = last;
        int i = 0;
        while (true) {
          int l = 2 * i + 1, r = l + 1, m = i;
          if (l < heap.length && heap[l].val < heap[m].val) m = l;
          if (r < heap.length && heap[r].val < heap[m].val) m = r;
          if (m == i) break;
          ListNode t = heap[m];
          heap[m] = heap[i];
          heap[i] = t;
          i = m;
        }
      }
      return top;
    }
    for (ListNode? head in lists) {
      if (head != null) push(head);
    }
    ListNode dummy = ListNode(0);
    ListNode tail = dummy;
    while (heap.isNotEmpty) {
      ListNode smallest = pop();
      tail.next = smallest;
      tail = smallest;
      if (smallest.next != null) push(smallest.next!);
    }
    return dummy.next;
  }
}
