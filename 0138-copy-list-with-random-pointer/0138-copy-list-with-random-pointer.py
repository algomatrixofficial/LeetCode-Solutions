"""
Brute Force

class Solution:
    def copyRandomList(self, head: 'Optional[Node]') -> 'Optional[Node]':
        if not head:
            return None
        copy_head = Node(head.val)
        tail, curr = copy_head, head.next
        while curr:
            tail.next = Node(curr.val)
            tail = tail.next
            curr = curr.next
        curr, copy = head, copy_head
        while curr:
            if curr.random:
                index, walker = 0, head
                while walker is not curr.random:
                    walker = walker.next
                    index += 1
                target = copy_head
                for _ in range(index):
                    target = target.next
                copy.random = target
            curr, copy = curr.next, copy.next
        return copy_head
"""

"""
Better Approach

class Solution:
    def copyRandomList(self, head: 'Optional[Node]') -> 'Optional[Node]':
        old_to_new = {None: None}
        curr = head
        while curr:
            old_to_new[curr] = Node(curr.val)
            curr = curr.next
        curr = head
        while curr:
            old_to_new[curr].next = old_to_new[curr.next]
            old_to_new[curr].random = old_to_new[curr.random]
            curr = curr.next
        return old_to_new[head]
"""

class Solution:
    def copyRandomList(self, head: 'Optional[Node]') -> 'Optional[Node]':
        if not head:
            return None
        curr = head
        while curr:
            copy = Node(curr.val)
            copy.next = curr.next
            curr.next = copy
            curr = copy.next
        curr = head
        while curr:
            if curr.random:
                curr.next.random = curr.random.next
            curr = curr.next.next
        curr, copy_head = head, head.next
        while curr:
            copy = curr.next
            curr.next = copy.next
            if copy.next:
                copy.next = copy.next.next
            curr = curr.next
        return copy_head