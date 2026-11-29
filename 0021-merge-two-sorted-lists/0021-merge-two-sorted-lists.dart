/*
Brute Force

class Solution {
  ListNode? mergeTwoLists(ListNode? list1, ListNode? list2) {
    List<int> v = [];
    for (var p = list1; p != null; p = p.next) v.add(p.val);
    for (var p = list2; p != null; p = p.next) v.add(p.val);
    v.sort();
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
  ListNode? mergeTwoLists(ListNode? list1, ListNode? list2) {
    if (list1 == null) return list2;
    if (list2 == null) return list1;
    if (list1.val <= list2.val) {
      list1.next = mergeTwoLists(list1.next, list2);
      return list1;
    }
    list2.next = mergeTwoLists(list1, list2.next);
    return list2;
  }
}
*/

class Solution {
  ListNode? mergeTwoLists(ListNode? list1, ListNode? list2) {
    ListNode dummy = ListNode(0);
    ListNode cur = dummy;
    while (list1 != null && list2 != null) {
      if (list1.val <= list2.val) {
        cur.next = list1;
        list1 = list1.next;
      } else {
        cur.next = list2;
        list2 = list2.next;
      }
      cur = cur.next!;
    }
    cur.next = list1 ?? list2;
    return dummy.next;
  }
}
