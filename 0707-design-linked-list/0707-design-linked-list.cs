/*
Brute Force

public class MyLinkedList {
    private int[] arr = new int[4];
    private int size = 0;

    public MyLinkedList() {}

    public int Get(int index) {
        if (index >= size) return -1;
        return arr[index];
    }

    public void AddAtHead(int val) => AddAtIndex(0, val);

    public void AddAtTail(int val) => AddAtIndex(size, val);

    public void AddAtIndex(int index, int val) {
        if (index > size) return;
        if (size == arr.Length) Array.Resize(ref arr, arr.Length * 2);
        for (int i = size; i > index; i--) arr[i] = arr[i - 1];
        arr[index] = val;
        size++;
    }

    public void DeleteAtIndex(int index) {
        if (index >= size) return;
        for (int i = index; i < size - 1; i++) arr[i] = arr[i + 1];
        size--;
    }
}
*/

/*
Better Approach

public class MyLinkedList {
    private class Node {
        public int val;
        public Node next;
        public Node(int val) { this.val = val; }
    }

    private readonly Node dummy = new Node(0);
    private int size = 0;

    public MyLinkedList() {}

    public int Get(int index) {
        if (index >= size) return -1;
        Node curr = dummy.next;
        for (int i = 0; i < index; i++) curr = curr.next;
        return curr.val;
    }

    public void AddAtHead(int val) => AddAtIndex(0, val);

    public void AddAtTail(int val) => AddAtIndex(size, val);

    public void AddAtIndex(int index, int val) {
        if (index > size) return;
        Node prev = dummy;
        for (int i = 0; i < index; i++) prev = prev.next;
        Node node = new Node(val);
        node.next = prev.next;
        prev.next = node;
        size++;
    }

    public void DeleteAtIndex(int index) {
        if (index >= size) return;
        Node prev = dummy;
        for (int i = 0; i < index; i++) prev = prev.next;
        prev.next = prev.next.next;
        size--;
    }
}
*/

public class MyLinkedList {
    private class Node {
        public int val;
        public Node prev, next;
        public Node(int val) { this.val = val; }
    }

    private readonly Node head = new Node(0), tail = new Node(0);
    private int size = 0;

    public MyLinkedList() {
        head.next = tail;
        tail.prev = head;
    }

    private Node NodeAt(int index) {
        Node curr;
        if (index < size - index) {
            curr = head.next;
            for (int i = 0; i < index; i++) curr = curr.next;
        } else {
            curr = tail.prev;
            for (int i = 0; i < size - 1 - index; i++) curr = curr.prev;
        }
        return curr;
    }

    public int Get(int index) {
        if (index >= size) return -1;
        return NodeAt(index).val;
    }

    public void AddAtHead(int val) => AddAtIndex(0, val);

    public void AddAtTail(int val) => AddAtIndex(size, val);

    public void AddAtIndex(int index, int val) {
        if (index > size) return;
        Node after = index == size ? tail : NodeAt(index);
        Node before = after.prev;
        Node node = new Node(val);
        node.prev = before;
        node.next = after;
        before.next = node;
        after.prev = node;
        size++;
    }

    public void DeleteAtIndex(int index) {
        if (index >= size) return;
        Node node = NodeAt(index);
        node.prev.next = node.next;
        node.next.prev = node.prev;
        size--;
    }
}