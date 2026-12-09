/*
Brute Force

class MyStack {
    private q1: number[] = [];
    private q2: number[] = [];

    constructor() {
    }

    push(x: number): void {
        this.q1.push(x);
    }

    pop(): number {
        while (this.q1.length > 1) {
            this.q2.push(this.q1.shift()!);
        }
        const last = this.q1.shift()!;
        [this.q1, this.q2] = [this.q2, this.q1];
        return last;
    }

    top(): number {
        while (this.q1.length > 1) {
            this.q2.push(this.q1.shift()!);
        }
        const last = this.q1.shift()!;
        this.q2.push(last);
        [this.q1, this.q2] = [this.q2, this.q1];
        return last;
    }

    empty(): boolean {
        return this.q1.length === 0;
    }
}
*/

/*
Better Approach

class MyStack {
    private q1: number[] = [];
    private q2: number[] = [];

    constructor() {
    }

    push(x: number): void {
        this.q2.push(x);
        while (this.q1.length > 0) {
            this.q2.push(this.q1.shift()!);
        }
        [this.q1, this.q2] = [this.q2, this.q1];
    }

    pop(): number {
        return this.q1.shift()!;
    }

    top(): number {
        return this.q1[0];
    }

    empty(): boolean {
        return this.q1.length === 0;
    }
}
*/

class MyStack {
    private q: number[] = [];

    constructor() {
    }

    push(x: number): void {
        this.q.push(x);
        const n = this.q.length;
        for (let i = 0; i < n - 1; i++) {
            this.q.push(this.q.shift()!);
        }
    }

    pop(): number {
        return this.q.shift()!;
    }

    top(): number {
        return this.q[0];
    }

    empty(): boolean {
        return this.q.length === 0;
    }
}
