/*
Brute Force

import 'dart:collection';

class MyStack {
  Queue<int> q1 = Queue<int>();
  Queue<int> q2 = Queue<int>();

  MyStack() {}

  void push(int x) {
    q1.add(x);
  }

  int pop() {
    while (q1.length > 1) {
      q2.add(q1.removeFirst());
    }
    int last = q1.removeFirst();
    Queue<int> temp = q1;
    q1 = q2;
    q2 = temp;
    return last;
  }

  int top() {
    while (q1.length > 1) {
      q2.add(q1.removeFirst());
    }
    int last = q1.removeFirst();
    q2.add(last);
    Queue<int> temp = q1;
    q1 = q2;
    q2 = temp;
    return last;
  }

  bool empty() {
    return q1.isEmpty;
  }
}
*/

/*
Better Approach

import 'dart:collection';

class MyStack {
  Queue<int> q1 = Queue<int>();
  Queue<int> q2 = Queue<int>();

  MyStack() {}

  void push(int x) {
    q2.add(x);
    while (q1.isNotEmpty) {
      q2.add(q1.removeFirst());
    }
    Queue<int> temp = q1;
    q1 = q2;
    q2 = temp;
  }

  int pop() {
    return q1.removeFirst();
  }

  int top() {
    return q1.first;
  }

  bool empty() {
    return q1.isEmpty;
  }
}
*/

import 'dart:collection';

class MyStack {
  final Queue<int> q = Queue<int>();

  MyStack() {}

  void push(int x) {
    q.add(x);
    int n = q.length;
    for (int i = 0; i < n - 1; i++) {
      q.add(q.removeFirst());
    }
  }

  int pop() {
    return q.removeFirst();
  }

  int top() {
    return q.first;
  }

  bool empty() {
    return q.isEmpty;
  }
}
