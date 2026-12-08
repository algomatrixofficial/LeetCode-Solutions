/*
Brute Force

class MyLinkedList {
    private int[] arr = new int[4];
    private int size = 0;

    public MyLinkedList() {}

    public int get(int index) {
        if (index >= size) return -1;
        return arr[index];
    }

    public void addAtHead(int val) { addAtIndex(0, val); }

    public void addAtTail(int val) { addAtIndex(size, val); }

    public void addAtIndex(int index, int val) {
        if (index > size) return;
        if (size == arr.length) arr = Arrays.copyOf(arr, arr.length * 2);
        for (int i = size; i > index; i--) arr[i] = arr[i - 1];
        arr[index] = val;
        size++;
    }

    public void deleteAtIndex(int index) {
        if (index >= size) return;
        for (int i = index; i < size - 1; i++) arr[i] = arr[i + 1];
        size--;
    }
}
*/

/*
Better Approach

class MyLinkedList {
    private static class Node {
        int val;
        Node next;
        Node(int val) { this.val = val; }
    }

    private final Node dummy = new Node(0);
    private int size = 0;

    public MyLinkedList() {}

    public int get(int index) {
        if (index >= size) return -1;
        Node curr = dummy.next;
        for (int i = 0; i < index; i++) curr = curr.next;
        return curr.val;
    }

    public void addAtHead(int val) { addAtIndex(0, val); }

    public void addAtTail(int val) { addAtIndex(size, val); }

    public void addAtIndex(int index, int val) {
        if (index > size) return;
        Node prev = dummy;
        for (int i = 0; i < index; i++) prev = prev.next;
        Node node = new Node(val);
        node.next = prev.next;
        prev.next = node;
        size++;
    }

    public void deleteAtIndex(int index) {
        if (index >= size) return;
        Node prev = dummy;
        for (int i = 0; i < index; i++) prev = prev.next;
        prev.next = prev.next.next;
        size--;
    }
}
*/

class MyLinkedList {
    private static class Node {
        int val;
        Node prev, next;
        Node(int val) { this.val = val; }
    }

    private final Node head = new Node(0), tail = new Node(0);
    private int size = 0;

    public MyLinkedList() {
        head.next = tail;
        tail.prev = head;
    }

    private Node nodeAt(int index) {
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

    public int get(int index) {
        if (index >= size) return -1;
        return nodeAt(index).val;
    }

    public void addAtHead(int val) { addAtIndex(0, val); }

    public void addAtTail(int val) { addAtIndex(size, val); }

    public void addAtIndex(int index, int val) {
        if (index > size) return;
        Node after = index == size ? tail : nodeAt(index);
        Node before = after.prev;
        Node node = new Node(val);
        node.prev = before;
        node.next = after;
        before.next = node;
        after.prev = node;
        size++;
    }

    public void deleteAtIndex(int index) {
        if (index >= size) return;
        Node node = nodeAt(index);
        node.prev.next = node.next;
        node.next.prev = node.prev;
        size--;
    }
}