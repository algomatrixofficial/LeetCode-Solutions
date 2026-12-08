/*
Brute Force

class MyLinkedList {
  final List<int> arr = [];

  MyLinkedList() {}

  int get(int index) => index < arr.length ? arr[index] : -1;

  void addAtHead(int val) => addAtIndex(0, val);

  void addAtTail(int val) => addAtIndex(arr.length, val);

  void addAtIndex(int index, int val) {
    if (index <= arr.length) arr.insert(index, val);
  }

  void deleteAtIndex(int index) {
    if (index < arr.length) arr.removeAt(index);
  }
}
*/

/*
Better Approach

class SinglyNode {
  int val;
  SinglyNode? next;
  SinglyNode(this.val, [this.next]);
}

class MyLinkedList {
  final SinglyNode dummy = SinglyNode(0);
  int size = 0;

  MyLinkedList() {}

  int get(int index) {
    if (index >= size) return -1;
    SinglyNode curr = dummy.next!;
    for (int i = 0; i < index; i++) curr = curr.next!;
    return curr.val;
  }

  void addAtHead(int val) => addAtIndex(0, val);

  void addAtTail(int val) => addAtIndex(size, val);

  void addAtIndex(int index, int val) {
    if (index > size) return;
    SinglyNode prev = dummy;
    for (int i = 0; i < index; i++) prev = prev.next!;
    prev.next = SinglyNode(val, prev.next);
    size++;
  }

  void deleteAtIndex(int index) {
    if (index >= size) return;
    SinglyNode prev = dummy;
    for (int i = 0; i < index; i++) prev = prev.next!;
    prev.next = prev.next!.next;
    size--;
  }
}
*/

class DoublyNode {
  int val;
  DoublyNode? prev;
  DoublyNode? next;
  DoublyNode(this.val);
}

class MyLinkedList {
  final DoublyNode head = DoublyNode(0);
  final DoublyNode tail = DoublyNode(0);
  int size = 0;

  MyLinkedList() {
    head.next = tail;
    tail.prev = head;
  }

  DoublyNode nodeAt(int index) {
    DoublyNode curr;
    if (index < size - index) {
      curr = head.next!;
      for (int i = 0; i < index; i++) curr = curr.next!;
    } else {
      curr = tail.prev!;
      for (int i = 0; i < size - 1 - index; i++) curr = curr.prev!;
    }
    return curr;
  }

  int get(int index) {
    if (index >= size) return -1;
    return nodeAt(index).val;
  }

  void addAtHead(int val) => addAtIndex(0, val);

  void addAtTail(int val) => addAtIndex(size, val);

  void addAtIndex(int index, int val) {
    if (index > size) return;
    DoublyNode after = index == size ? tail : nodeAt(index);
    DoublyNode before = after.prev!;
    DoublyNode node = DoublyNode(val);
    node.prev = before;
    node.next = after;
    before.next = node;
    after.prev = node;
    size++;
  }

  void deleteAtIndex(int index) {
    if (index >= size) return;
    DoublyNode node = nodeAt(index);
    node.prev!.next = node.next;
    node.next!.prev = node.prev;
    size--;
  }
}