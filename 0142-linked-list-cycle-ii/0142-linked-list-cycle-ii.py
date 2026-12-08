"""
Brute Force

class Solution(object):
    def detectCycle(self, head):
        curr = head
        while curr:
            check = head
            while True:
                if curr.next is check:
                    return check
                if check is curr:
                    break
                check = check.next
            curr = curr.next
        return None
"""

"""
Better Approach

class Solution(object):
    def detectCycle(self, head):
        visited = set()
        curr = head
        while curr:
            if curr in visited:
                return curr
            visited.add(curr)
            curr = curr.next
        return None
"""

class Solution(object):
    def detectCycle(self, head):
        slow = fast = head
        while fast and fast.next:
            slow = slow.next
            fast = fast.next.next
            if slow is fast:
                slow = head
                while slow is not fast:
                    slow = slow.next
                    fast = fast.next
                return slow
        return None