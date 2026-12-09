/*
Brute Force

var MyStack = function() {
    this.q1 = [];
    this.q2 = [];
};

MyStack.prototype.push = function(x) {
    this.q1.push(x);
};

MyStack.prototype.pop = function() {
    while (this.q1.length > 1) {
        this.q2.push(this.q1.shift());
    }
    const last = this.q1.shift();
    [this.q1, this.q2] = [this.q2, this.q1];
    return last;
};

MyStack.prototype.top = function() {
    while (this.q1.length > 1) {
        this.q2.push(this.q1.shift());
    }
    const last = this.q1.shift();
    this.q2.push(last);
    [this.q1, this.q2] = [this.q2, this.q1];
    return last;
};

MyStack.prototype.empty = function() {
    return this.q1.length === 0;
};
*/

/*
Better Approach

var MyStack = function() {
    this.q1 = [];
    this.q2 = [];
};

MyStack.prototype.push = function(x) {
    this.q2.push(x);
    while (this.q1.length > 0) {
        this.q2.push(this.q1.shift());
    }
    [this.q1, this.q2] = [this.q2, this.q1];
};

MyStack.prototype.pop = function() {
    return this.q1.shift();
};

MyStack.prototype.top = function() {
    return this.q1[0];
};

MyStack.prototype.empty = function() {
    return this.q1.length === 0;
};
*/

var MyStack = function() {
    this.q = [];
};

MyStack.prototype.push = function(x) {
    this.q.push(x);
    const n = this.q.length;
    for (let i = 0; i < n - 1; i++) {
        this.q.push(this.q.shift());
    }
};

MyStack.prototype.pop = function() {
    return this.q.shift();
};

MyStack.prototype.top = function() {
    return this.q[0];
};

MyStack.prototype.empty = function() {
    return this.q.length === 0;
};
