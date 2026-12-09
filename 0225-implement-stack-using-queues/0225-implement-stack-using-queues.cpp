/*
Brute Force

class MyStack {
    queue<int> q1, q2;

public:
    MyStack() {
    }

    void push(int x) {
        q1.push(x);
    }

    int pop() {
        while (q1.size() > 1) {
            q2.push(q1.front());
            q1.pop();
        }
        int last = q1.front();
        q1.pop();
        swap(q1, q2);
        return last;
    }

    int top() {
        while (q1.size() > 1) {
            q2.push(q1.front());
            q1.pop();
        }
        int last = q1.front();
        q1.pop();
        q2.push(last);
        swap(q1, q2);
        return last;
    }

    bool empty() {
        return q1.empty();
    }
};
*/

/*
Better Approach

class MyStack {
    queue<int> q1, q2;

public:
    MyStack() {
    }

    void push(int x) {
        q2.push(x);
        while (!q1.empty()) {
            q2.push(q1.front());
            q1.pop();
        }
        swap(q1, q2);
    }

    int pop() {
        int x = q1.front();
        q1.pop();
        return x;
    }

    int top() {
        return q1.front();
    }

    bool empty() {
        return q1.empty();
    }
};
*/

class MyStack {
    queue<int> q;

public:
    MyStack() {
    }

    void push(int x) {
        q.push(x);
        int n = q.size();
        for (int i = 0; i < n - 1; i++) {
            q.push(q.front());
            q.pop();
        }
    }

    int pop() {
        int x = q.front();
        q.pop();
        return x;
    }

    int top() {
        return q.front();
    }

    bool empty() {
        return q.empty();
    }
};
