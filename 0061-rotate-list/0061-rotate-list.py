"""
Brute Force

class Solution:
    def rotateRight(self, head: Optional[ListNode], k: int) -> Optional[ListNode]:
        if not head or not head.next:
            return head
        for _ in range(k):
            prev = head
            while prev.next.next:
                prev = prev.next
            last = prev.next
            prev.next = None
            last.next = head
            head = last
        return head
"""

"""
Better Approach

class Solution:
    def rotateRight(self, head: Optional[ListNode], k: int) -> Optional[ListNode]:
        if not head or not head.next:
            return head
        n, curr = 0, head
        while curr:
            n += 1
            curr = curr.next
        for _ in range(k % n):
            prev = head
            while prev.next.next:
                prev = prev.next
            last = prev.next
            prev.next = None
            last.next = head
            head = last
        return head
"""

class Solution:
    def rotateRight(self, head: Optional[ListNode], k: int) -> Optional[ListNode]:
        if not head or not head.next:
            return head
        length, tail = 1, head
        while tail.next:
            tail = tail.next
            length += 1
        k %= length
        if k == 0:
            return head
        tail.next = head
        new_tail = head
        for _ in range(length - k - 1):
            new_tail = new_tail.next
        head = new_tail.next
        new_tail.next = None
        return head