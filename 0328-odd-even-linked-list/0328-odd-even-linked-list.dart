/*
Brute Force

class Solution {
  ListNode? oddEvenList(ListNode? head) {
    if (head == null) return head;
    List<int> values = [];
    ListNode? curr = head;
    while (curr != null && curr.next != null) {
      values.add(curr.val);
      curr = curr.next!.next;
    }
    if (curr != null) values.add(curr.val);
    curr = head.next;
    while (curr != null && curr.next != null) {
      values.add(curr.val);
      curr = curr.next!.next;
    }
    if (curr != null) values.add(curr.val);
    int i = 0;
    for (curr = head; curr != null; curr = curr.next) curr.val = values[i++];
    return head;
  }
}
*/

/*
Better Approach

class Solution {
  ListNode? oddEvenList(ListNode? head) {
    if (head == null) return head;
    List<ListNode> odds = [], evens = [];
    int index = 1;
    for (ListNode? curr = head; curr != null; curr = curr.next, index++) {
      if (index % 2 == 1) odds.add(curr);
      else evens.add(curr);
    }
    List<ListNode> nodes = [...odds, ...evens];
    for (int i = 0; i < nodes.length - 1; i++) nodes[i].next = nodes[i + 1];
    nodes.last.next = null;
    return nodes[0];
  }
}
*/

class Solution {
  ListNode? oddEvenList(ListNode? head) {
    if (head == null || head.next == null) return head;
    ListNode odd = head;
    ListNode? even = head.next;
    ListNode? evenHead = even;
    while (even != null && even.next != null) {
      odd.next = even.next;
      odd = odd.next!;
      even.next = odd.next;
      even = even.next;
    }
    odd.next = evenHead;
    return head;
  }
}