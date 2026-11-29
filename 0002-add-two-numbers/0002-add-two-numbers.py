"""
Brute Force

class Solution:
    def addTwoNumbers(self, l1: Optional[ListNode], l2: Optional[ListNode]) -> Optional[ListNode]:
        a, b = [], []
        while l1:
            a.append(l1.val)
            l1 = l1.next
        while l2:
            b.append(l2.val)
            l2 = l2.next
        digits = []
        carry = 0
        for i in range(max(len(a), len(b))):
            s = carry + (a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0)
            digits.append(s % 10)
            carry = s // 10
        if carry:
            digits.append(carry)
        dummy = cur = ListNode(0)
        for d in digits:
            cur.next = ListNode(d)
            cur = cur.next
        return dummy.next
"""

"""
Better Approach

class Solution:
    def addTwoNumbers(self, l1: Optional[ListNode], l2: Optional[ListNode]) -> Optional[ListNode]:
        def add(a, b, carry):
            if not a and not b and not carry:
                return None
            s = carry + (a.val if a else 0) + (b.val if b else 0)
            node = ListNode(s % 10)
            node.next = add(a.next if a else None, b.next if b else None, s // 10)
            return node
        return add(l1, l2, 0)
"""

class Solution:
    def addTwoNumbers(self, l1: Optional[ListNode], l2: Optional[ListNode]) -> Optional[ListNode]:
        dummy = cur = ListNode(0)
        carry = 0
        while l1 or l2 or carry:
            s = carry
            if l1:
                s += l1.val
                l1 = l1.next
            if l2:
                s += l2.val
                l2 = l2.next
            cur.next = ListNode(s % 10)
            cur = cur.next
            carry = s // 10
        return dummy.next
