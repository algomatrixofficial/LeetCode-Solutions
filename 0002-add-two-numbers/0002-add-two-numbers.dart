/*
Brute Force

class Solution {
  ListNode? addTwoNumbers(ListNode? l1, ListNode? l2) {
    List<int> a = [], b = [];
    for (var p = l1; p != null; p = p.next) a.add(p.val);
    for (var p = l2; p != null; p = p.next) b.add(p.val);
    List<int> sum = [];
    int carry = 0;
    int n = a.length > b.length ? a.length : b.length;
    for (int i = 0; i < n; i++) {
      int s = carry + (i < a.length ? a[i] : 0) + (i < b.length ? b[i] : 0);
      sum.add(s % 10);
      carry = s ~/ 10;
    }
    if (carry > 0) sum.add(carry);
    ListNode dummy = ListNode(0);
    ListNode cur = dummy;
    for (int d in sum) {
      cur.next = ListNode(d);
      cur = cur.next!;
    }
    return dummy.next;
  }
}
*/

/*
Better Approach

class Solution {
  ListNode? addTwoNumbers(ListNode? l1, ListNode? l2) {
    return add(l1, l2, 0);
  }

  ListNode? add(ListNode? a, ListNode? b, int carry) {
    if (a == null && b == null && carry == 0) return null;
    int s = carry + (a?.val ?? 0) + (b?.val ?? 0);
    return ListNode(s % 10, add(a?.next, b?.next, s ~/ 10));
  }
}
*/

class Solution {
  ListNode? addTwoNumbers(ListNode? l1, ListNode? l2) {
    ListNode dummy = ListNode(0);
    ListNode cur = dummy;
    int carry = 0;
    while (l1 != null || l2 != null || carry != 0) {
      int s = carry;
      if (l1 != null) {
        s += l1.val;
        l1 = l1.next;
      }
      if (l2 != null) {
        s += l2.val;
        l2 = l2.next;
      }
      cur.next = ListNode(s % 10);
      cur = cur.next!;
      carry = s ~/ 10;
    }
    return dummy.next;
  }
}
