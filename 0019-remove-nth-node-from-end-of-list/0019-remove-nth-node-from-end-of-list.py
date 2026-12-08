"""
Brute Force

class Solution(object):
    def removeNthFromEnd(self, head, n):
        count, curr = 0, head
        while curr:
            count += 1
            curr = curr.next
        if count == n:
            return head.next
        curr = head
        for _ in range(count - n - 1):
            curr = curr.next
        curr.next = curr.next.next
        return head
"""

"""
Better Approach

class Solution(object):
    def removeNthFromEnd(self, head, n):
        nodes, curr = [], head
        while curr:
            nodes.append(curr)
            curr = curr.next
        index = len(nodes) - n
        if index == 0:
            return head.next
        nodes[index - 1].next = nodes[index].next
        return head
"""

class Solution(object):
    def removeNthFromEnd(self, head, n):
        dummy = ListNode(0, head)
        slow = fast = dummy
        for _ in range(n):
            fast = fast.next
        while fast.next:
            slow = slow.next
            fast = fast.next
        slow.next = slow.next.next
        return dummy.next