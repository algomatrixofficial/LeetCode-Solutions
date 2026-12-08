/*
Brute Force

class Solution {
    public Node copyRandomList(Node head) {
        if (head == null) return null;
        Node copyHead = new Node(head.val);
        Node tail = copyHead;
        for (Node curr = head.next; curr != null; curr = curr.next) {
            tail.next = new Node(curr.val);
            tail = tail.next;
        }
        Node copy = copyHead;
        for (Node curr = head; curr != null; curr = curr.next, copy = copy.next) {
            if (curr.random == null) continue;
            int index = 0;
            for (Node walker = head; walker != curr.random; walker = walker.next) index++;
            Node target = copyHead;
            for (int count = 1; count <= index; count++) target = target.next;
            copy.random = target;
        }
        return copyHead;
    }
}
*/

/*
Better Approach

class Solution {
    public Node copyRandomList(Node head) {
        Map<Node, Node> map = new HashMap<>();
        map.put(null, null);
        for (Node curr = head; curr != null; curr = curr.next) map.put(curr, new Node(curr.val));
        for (Node curr = head; curr != null; curr = curr.next) {
            map.get(curr).next = map.get(curr.next);
            map.get(curr).random = map.get(curr.random);
        }
        return map.get(head);
    }
}
*/

class Solution {
    public Node copyRandomList(Node head) {
        if (head == null) return null;
        for (Node curr = head; curr != null; ) {
            Node copy = new Node(curr.val);
            copy.next = curr.next;
            curr.next = copy;
            curr = copy.next;
        }
        for (Node curr = head; curr != null; curr = curr.next.next)
            if (curr.random != null) curr.next.random = curr.random.next;
        Node copyHead = head.next;
        for (Node curr = head; curr != null; curr = curr.next) {
            Node copy = curr.next;
            curr.next = copy.next;
            if (copy.next != null) copy.next = copy.next.next;
        }
        return copyHead;
    }
}