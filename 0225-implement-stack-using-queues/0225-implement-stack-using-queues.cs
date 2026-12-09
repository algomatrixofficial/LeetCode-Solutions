/*
Brute Force

public class MyStack {
    private Queue<int> q1 = new Queue<int>();
    private Queue<int> q2 = new Queue<int>();

    public MyStack() {
    }

    public void Push(int x) {
        q1.Enqueue(x);
    }

    public int Pop() {
        while (q1.Count > 1) {
            q2.Enqueue(q1.Dequeue());
        }
        int last = q1.Dequeue();
        (q1, q2) = (q2, q1);
        return last;
    }

    public int Top() {
        while (q1.Count > 1) {
            q2.Enqueue(q1.Dequeue());
        }
        int last = q1.Dequeue();
        q2.Enqueue(last);
        (q1, q2) = (q2, q1);
        return last;
    }

    public bool Empty() {
        return q1.Count == 0;
    }
}
*/

/*
Better Approach

public class MyStack {
    private Queue<int> q1 = new Queue<int>();
    private Queue<int> q2 = new Queue<int>();

    public MyStack() {
    }

    public void Push(int x) {
        q2.Enqueue(x);
        while (q1.Count > 0) {
            q2.Enqueue(q1.Dequeue());
        }
        (q1, q2) = (q2, q1);
    }

    public int Pop() {
        return q1.Dequeue();
    }

    public int Top() {
        return q1.Peek();
    }

    public bool Empty() {
        return q1.Count == 0;
    }
}
*/

public class MyStack {
    private Queue<int> q = new Queue<int>();

    public MyStack() {
    }

    public void Push(int x) {
        q.Enqueue(x);
        int n = q.Count;
        for (int i = 0; i < n - 1; i++) {
            q.Enqueue(q.Dequeue());
        }
    }

    public int Pop() {
        return q.Dequeue();
    }

    public int Top() {
        return q.Peek();
    }

    public bool Empty() {
        return q.Count == 0;
    }
}
