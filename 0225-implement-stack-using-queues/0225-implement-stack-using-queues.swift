/*
Brute Force

class MyStack {
    private var q1: [Int] = []
    private var q2: [Int] = []

    init() {
    }

    func push(_ x: Int) {
        q1.append(x)
    }

    func pop() -> Int {
        while q1.count > 1 {
            q2.append(q1.removeFirst())
        }
        let last = q1.removeFirst()
        (q1, q2) = (q2, q1)
        return last
    }

    func top() -> Int {
        while q1.count > 1 {
            q2.append(q1.removeFirst())
        }
        let last = q1.removeFirst()
        q2.append(last)
        (q1, q2) = (q2, q1)
        return last
    }

    func empty() -> Bool {
        return q1.isEmpty
    }
}
*/

/*
Better Approach

class MyStack {
    private var q1: [Int] = []
    private var q2: [Int] = []

    init() {
    }

    func push(_ x: Int) {
        q2.append(x)
        while !q1.isEmpty {
            q2.append(q1.removeFirst())
        }
        (q1, q2) = (q2, q1)
    }

    func pop() -> Int {
        return q1.removeFirst()
    }

    func top() -> Int {
        return q1[0]
    }

    func empty() -> Bool {
        return q1.isEmpty
    }
}
*/

class MyStack {
    private var q: [Int] = []

    init() {
    }

    func push(_ x: Int) {
        q.append(x)
        for _ in 0..<(q.count - 1) {
            q.append(q.removeFirst())
        }
    }

    func pop() -> Int {
        return q.removeFirst()
    }

    func top() -> Int {
        return q[0]
    }

    func empty() -> Bool {
        return q.isEmpty
    }
}
