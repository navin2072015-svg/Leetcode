"""
# Definition for a Node.
class Node:
    def __init__(self, x: int, next: 'Node' = None, random: 'Node' = None):
        self.val = int(x)
        self.next = next
        self.random = random
"""

class Solution:
    def copyRandomList(self, head: 'Optional[Node]') -> 'Optional[Node]':
        if not head :
            return None
        
        curr = head
        while curr is not None:
            newNode = Node(curr.val)
            newNode.next = curr.next
            curr.next = newNode
            curr = newNode.next

        curr = head
        while curr is not None:
            if curr.random is not None:
                curr.next.random = curr.random.next
            curr = curr.next.next
        

        curr = head
        newHead = head.next
        newcurr = newHead
        while curr is not None:
            curr.next = newcurr.next
            curr = curr.next
            if curr is not None:
                newcurr.next = curr.next
                newcurr = newcurr.next

        return newHead