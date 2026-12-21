/**
 * Definition for singly-linked list.
 * public class ListNode {
 *     int val;
 *     ListNode next;
 *     ListNode() {}
 *     ListNode(int val) { this.val = val; }
 *     ListNode(int val, ListNode next) { this.val = val; this.next = next; }
 * }
 */
class Solution {
    public ListNode oddEvenList(ListNode head) {
        if(head == null)
            return head;

        ArrayList<Integer> odd = new ArrayList<>();
        ArrayList<Integer> even = new ArrayList<>();

        int index = 1;
        ListNode curr = head;

        while(curr != null){
            if(index % 2 == 0){
                even.add(curr.val);

            }
            else{
                odd.add(curr.val);
            }
            index++;
            curr = curr.next;

        }


        ListNode dummy = new ListNode(0);
        curr = dummy;

        for(int data : odd){
            curr.next = new ListNode(data);
            curr = curr.next;
        }

         for(int data : even){
            curr.next = new ListNode(data);
            curr = curr.next;
        }

        return dummy.next;
        
    }
}