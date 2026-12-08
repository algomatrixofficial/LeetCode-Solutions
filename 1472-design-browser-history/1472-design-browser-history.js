/*
Brute Force

class BrowserHistory {
    constructor(homepage) {
        this.pages = [homepage];
        this.cur = 0;
    }

    visit(url) {
        while (this.pages.length - 1 > this.cur) this.pages.pop();
        this.pages.push(url);
        this.cur++;
    }

    back(steps) {
        this.cur = Math.max(0, this.cur - steps);
        return this.pages[this.cur];
    }

    forward(steps) {
        this.cur = Math.min(this.pages.length - 1, this.cur + steps);
        return this.pages[this.cur];
    }
}
*/

/*
Better Approach

class BrowserHistory {
    constructor(homepage) {
        this.backStack = [];
        this.forwardStack = [];
        this.current = homepage;
    }

    visit(url) {
        this.backStack.push(this.current);
        this.current = url;
        this.forwardStack = [];
    }

    back(steps) {
        while (steps > 0 && this.backStack.length > 0) {
            this.forwardStack.push(this.current);
            this.current = this.backStack.pop();
            steps--;
        }
        return this.current;
    }

    forward(steps) {
        while (steps > 0 && this.forwardStack.length > 0) {
            this.backStack.push(this.current);
            this.current = this.forwardStack.pop();
            steps--;
        }
        return this.current;
    }
}
*/

class BrowserHistory {
    constructor(homepage) {
        this.cur = { url: homepage, prev: null, next: null };
    }

    visit(url) {
        const node = { url, prev: this.cur, next: null };
        this.cur.next = node;
        this.cur = node;
    }

    back(steps) {
        while (steps > 0 && this.cur.prev !== null) {
            this.cur = this.cur.prev;
            steps--;
        }
        return this.cur.url;
    }

    forward(steps) {
        while (steps > 0 && this.cur.next !== null) {
            this.cur = this.cur.next;
            steps--;
        }
        return this.cur.url;
    }
}