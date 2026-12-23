# Definition for singly-linked list.
# class ListNode:
#     def __init__(self, val=0, next=None):
#         self.val = val
#         self.next = next
class Solution:
    def partition(self, head: ListNode | None, x: int) -> ListNode | None:
        if not head :
            return None
        
        small_dummy = ListNode(0)
        large_dummy = ListNode(0)

        small_tail = small_dummy
        large_tail = large_dummy

        curr = head

        while curr is not None:
            if curr.val < x:
                small_tail.next = curr
                small_tail = small_tail.next
            else:
                large_tail.next = curr
                large_tail = large_tail.next

            curr = curr.next
        large_tail.next = None
        small_tail.next = large_dummy.next
        return small_dummy.next  
        