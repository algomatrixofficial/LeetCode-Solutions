/*
Brute Force

type MyStack struct {
    q1 []int
    q2 []int
}

func Constructor() MyStack {
    return MyStack{}
}

func (this *MyStack) Push(x int) {
    this.q1 = append(this.q1, x)
}

func (this *MyStack) Pop() int {
    for len(this.q1) > 1 {
        this.q2 = append(this.q2, this.q1[0])
        this.q1 = this.q1[1:]
    }
    last := this.q1[0]
    this.q1 = this.q1[1:]
    this.q1, this.q2 = this.q2, this.q1
    return last
}

func (this *MyStack) Top() int {
    for len(this.q1) > 1 {
        this.q2 = append(this.q2, this.q1[0])
        this.q1 = this.q1[1:]
    }
    last := this.q1[0]
    this.q1 = this.q1[1:]
    this.q2 = append(this.q2, last)
    this.q1, this.q2 = this.q2, this.q1
    return last
}

func (this *MyStack) Empty() bool {
    return len(this.q1) == 0
}
*/

/*
Better Approach

type MyStack struct {
    q1 []int
    q2 []int
}

func Constructor() MyStack {
    return MyStack{}
}

func (this *MyStack) Push(x int) {
    this.q2 = append(this.q2, x)
    for len(this.q1) > 0 {
        this.q2 = append(this.q2, this.q1[0])
        this.q1 = this.q1[1:]
    }
    this.q1, this.q2 = this.q2, this.q1
}

func (this *MyStack) Pop() int {
    x := this.q1[0]
    this.q1 = this.q1[1:]
    return x
}

func (this *MyStack) Top() int {
    return this.q1[0]
}

func (this *MyStack) Empty() bool {
    return len(this.q1) == 0
}
*/

type MyStack struct {
    q []int
}

func Constructor() MyStack {
    return MyStack{}
}

func (this *MyStack) Push(x int) {
    this.q = append(this.q, x)
    n := len(this.q)
    for i := 0; i < n-1; i++ {
        this.q = append(this.q, this.q[0])
        this.q = this.q[1:]
    }
}

func (this *MyStack) Pop() int {
    x := this.q[0]
    this.q = this.q[1:]
    return x
}

func (this *MyStack) Top() int {
    return this.q[0]
}

func (this *MyStack) Empty() bool {
    return len(this.q) == 0
}
