/*
Brute Force

public class Solution {
    public ListNode MergeTwoLists(ListNode list1, ListNode list2) {
        var v = new List<int>();
        for (var p = list1; p != null; p = p.next) v.Add(p.val);
        for (var p = list2; p != null; p = p.next) v.Add(p.val);
        v.Sort();
        var dummy = new ListNode(0);
        var cur = dummy;
        foreach (int x in v) {
            cur.next = new ListNode(x);
            cur = cur.next;
        }
        return dummy.next;
    }
}
*/

/*
Better Approach

public class Solution {
    public ListNode MergeTwoLists(ListNode list1, ListNode list2) {
        if (list1 == null) return list2;
        if (list2 == null) return list1;
        if (list1.val <= list2.val) {
            list1.next = MergeTwoLists(list1.next, list2);
            return list1;
        }
        list2.next = MergeTwoLists(list1, list2.next);
        return list2;
    }
}
*/

public class Solution {
    public ListNode MergeTwoLists(ListNode list1, ListNode list2) {
        var dummy = new ListNode(0);
        var cur = dummy;
        while (list1 != null && list2 != null) {
            if (list1.val <= list2.val) {
                cur.next = list1;
                list1 = list1.next;
            } else {
                cur.next = list2;
                list2 = list2.next;
            }
            cur = cur.next;
        }
        cur.next = list1 ?? list2;
        return dummy.next;
    }
}
