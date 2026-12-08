"""
Brute Force

class Solution:
    def deleteMiddle(self, head: Optional[ListNode]) -> Optional[ListNode]:
        if not head.next:
            return None
        nodes = []
        curr = head
        while curr:
            nodes.append(curr)
            curr = curr.next
        mid = len(nodes) // 2
        nodes[mid - 1].next = nodes[mid].next
        return head
"""

"""
Better Approach

class Solution:
    def deleteMiddle(self, head: Optional[ListNode]) -> Optional[ListNode]:
        if not head.next:
            return None
        n, curr = 0, head
        while curr:
            n += 1
            curr = curr.next
        curr = head
        for _ in range(n // 2 - 1):
            curr = curr.next
        curr.next = curr.next.next
        return head
"""

class Solution:
    def deleteMiddle(self, head: Optional[ListNode]) -> Optional[ListNode]:
        if not head.next:
            return None
        slow, fast = head, head.next.next
        while fast and fast.next:
            slow = slow.next
            fast = fast.next.next
        slow.next = slow.next.next
        return head