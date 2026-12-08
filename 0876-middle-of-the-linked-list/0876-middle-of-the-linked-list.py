"""
Brute Force

class Solution(object):
    def middleNode(self, head):
        nodes = []
        curr = head
        while curr:
            nodes.append(curr)
            curr = curr.next
        return nodes[len(nodes) // 2]
"""

"""
Better Approach

class Solution(object):
    def middleNode(self, head):
        n, curr = 0, head
        while curr:
            n += 1
            curr = curr.next
        curr = head
        for _ in range(n // 2):
            curr = curr.next
        return curr
"""

class Solution(object):
    def middleNode(self, head):
        slow = fast = head
        while fast and fast.next:
            slow = slow.next
            fast = fast.next.next
        return slow