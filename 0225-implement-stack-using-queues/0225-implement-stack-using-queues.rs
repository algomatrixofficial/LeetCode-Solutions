/*
Brute Force

use std::collections::VecDeque;

struct MyStack {
    q1: VecDeque<i32>,
    q2: VecDeque<i32>,
}

impl MyStack {
    fn new() -> Self {
        MyStack { q1: VecDeque::new(), q2: VecDeque::new() }
    }

    fn push(&mut self, x: i32) {
        self.q1.push_back(x);
    }

    fn pop(&mut self) -> i32 {
        while self.q1.len() > 1 {
            let front = self.q1.pop_front().unwrap();
            self.q2.push_back(front);
        }
        let last = self.q1.pop_front().unwrap();
        std::mem::swap(&mut self.q1, &mut self.q2);
        last
    }

    fn top(&mut self) -> i32 {
        while self.q1.len() > 1 {
            let front = self.q1.pop_front().unwrap();
            self.q2.push_back(front);
        }
        let last = self.q1.pop_front().unwrap();
        self.q2.push_back(last);
        std::mem::swap(&mut self.q1, &mut self.q2);
        last
    }

    fn empty(&self) -> bool {
        self.q1.is_empty()
    }
}
*/

/*
Better Approach

use std::collections::VecDeque;

struct MyStack {
    q1: VecDeque<i32>,
    q2: VecDeque<i32>,
}

impl MyStack {
    fn new() -> Self {
        MyStack { q1: VecDeque::new(), q2: VecDeque::new() }
    }

    fn push(&mut self, x: i32) {
        self.q2.push_back(x);
        while let Some(front) = self.q1.pop_front() {
            self.q2.push_back(front);
        }
        std::mem::swap(&mut self.q1, &mut self.q2);
    }

    fn pop(&mut self) -> i32 {
        self.q1.pop_front().unwrap()
    }

    fn top(&self) -> i32 {
        *self.q1.front().unwrap()
    }

    fn empty(&self) -> bool {
        self.q1.is_empty()
    }
}
*/

use std::collections::VecDeque;

struct MyStack {
    q: VecDeque<i32>,
}

impl MyStack {
    fn new() -> Self {
        MyStack { q: VecDeque::new() }
    }

    fn push(&mut self, x: i32) {
        self.q.push_back(x);
        for _ in 0..self.q.len() - 1 {
            let front = self.q.pop_front().unwrap();
            self.q.push_back(front);
        }
    }

    fn pop(&mut self) -> i32 {
        self.q.pop_front().unwrap()
    }

    fn top(&self) -> i32 {
        *self.q.front().unwrap()
    }

    fn empty(&self) -> bool {
        self.q.is_empty()
    }
}
