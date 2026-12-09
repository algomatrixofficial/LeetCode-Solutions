/*
Brute Force

import scala.collection.mutable

class MyStack() {
    private var q1 = mutable.Queue[Int]()
    private var q2 = mutable.Queue[Int]()

    def push(x: Int): Unit = {
        q1.enqueue(x)
    }

    def pop(): Int = {
        while (q1.size > 1) {
            q2.enqueue(q1.dequeue())
        }
        val last = q1.dequeue()
        val temp = q1
        q1 = q2
        q2 = temp
        last
    }

    def top(): Int = {
        while (q1.size > 1) {
            q2.enqueue(q1.dequeue())
        }
        val last = q1.dequeue()
        q2.enqueue(last)
        val temp = q1
        q1 = q2
        q2 = temp
        last
    }

    def empty(): Boolean = {
        q1.isEmpty
    }
}
*/

/*
Better Approach

import scala.collection.mutable

class MyStack() {
    private var q1 = mutable.Queue[Int]()
    private var q2 = mutable.Queue[Int]()

    def push(x: Int): Unit = {
        q2.enqueue(x)
        while (q1.nonEmpty) {
            q2.enqueue(q1.dequeue())
        }
        val temp = q1
        q1 = q2
        q2 = temp
    }

    def pop(): Int = {
        q1.dequeue()
    }

    def top(): Int = {
        q1.front
    }

    def empty(): Boolean = {
        q1.isEmpty
    }
}
*/

import scala.collection.mutable

class MyStack() {
    private val q = mutable.Queue[Int]()

    def push(x: Int): Unit = {
        q.enqueue(x)
        val n = q.size
        for (_ <- 0 until n - 1) {
            q.enqueue(q.dequeue())
        }
    }

    def pop(): Int = {
        q.dequeue()
    }

    def top(): Int = {
        q.front
    }

    def empty(): Boolean = {
        q.isEmpty
    }
}
