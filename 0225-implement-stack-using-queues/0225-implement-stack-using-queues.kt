/*
Brute Force

class MyStack() {
    private var q1 = ArrayDeque<Int>()
    private var q2 = ArrayDeque<Int>()

    fun push(x: Int) {
        q1.addLast(x)
    }

    fun pop(): Int {
        while (q1.size > 1) {
            q2.addLast(q1.removeFirst())
        }
        val last = q1.removeFirst()
        val temp = q1
        q1 = q2
        q2 = temp
        return last
    }

    fun top(): Int {
        while (q1.size > 1) {
            q2.addLast(q1.removeFirst())
        }
        val last = q1.removeFirst()
        q2.addLast(last)
        val temp = q1
        q1 = q2
        q2 = temp
        return last
    }

    fun empty(): Boolean {
        return q1.isEmpty()
    }
}
*/

/*
Better Approach

class MyStack() {
    private var q1 = ArrayDeque<Int>()
    private var q2 = ArrayDeque<Int>()

    fun push(x: Int) {
        q2.addLast(x)
        while (q1.isNotEmpty()) {
            q2.addLast(q1.removeFirst())
        }
        val temp = q1
        q1 = q2
        q2 = temp
    }

    fun pop(): Int {
        return q1.removeFirst()
    }

    fun top(): Int {
        return q1.first()
    }

    fun empty(): Boolean {
        return q1.isEmpty()
    }
}
*/

class MyStack() {
    private val q = ArrayDeque<Int>()

    fun push(x: Int) {
        q.addLast(x)
        repeat(q.size - 1) {
            q.addLast(q.removeFirst())
        }
    }

    fun pop(): Int {
        return q.removeFirst()
    }

    fun top(): Int {
        return q.first()
    }

    fun empty(): Boolean {
        return q.isEmpty()
    }
}
