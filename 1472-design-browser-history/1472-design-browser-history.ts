/*
Brute Force

class BrowserHistory {
    private pages: string[];
    private cur = 0;

    constructor(homepage: string) {
        this.pages = [homepage];
    }

    visit(url: string): void {
        while (this.pages.length - 1 > this.cur) this.pages.pop();
        this.pages.push(url);
        this.cur++;
    }

    back(steps: number): string {
        this.cur = Math.max(0, this.cur - steps);
        return this.pages[this.cur];
    }

    forward(steps: number): string {
        this.cur = Math.min(this.pages.length - 1, this.cur + steps);
        return this.pages[this.cur];
    }
}
*/

/*
Better Approach

class BrowserHistory {
    private backStack: string[] = [];
    private forwardStack: string[] = [];
    private current: string;

    constructor(homepage: string) {
        this.current = homepage;
    }

    visit(url: string): void {
        this.backStack.push(this.current);
        this.current = url;
        this.forwardStack = [];
    }

    back(steps: number): string {
        while (steps > 0 && this.backStack.length > 0) {
            this.forwardStack.push(this.current);
            this.current = this.backStack.pop()!;
            steps--;
        }
        return this.current;
    }

    forward(steps: number): string {
        while (steps > 0 && this.forwardStack.length > 0) {
            this.backStack.push(this.current);
            this.current = this.forwardStack.pop()!;
            steps--;
        }
        return this.current;
    }
}
*/

class PageNode {
    prev: PageNode | null = null;
    next: PageNode | null = null;
    constructor(public url: string) {}
}

class BrowserHistory {
    private cur: PageNode;

    constructor(homepage: string) {
        this.cur = new PageNode(homepage);
    }

    visit(url: string): void {
        const node = new PageNode(url);
        this.cur.next = node;
        node.prev = this.cur;
        this.cur = node;
    }

    back(steps: number): string {
        while (steps > 0 && this.cur.prev !== null) {
            this.cur = this.cur.prev;
            steps--;
        }
        return this.cur.url;
    }

    forward(steps: number): string {
        while (steps > 0 && this.cur.next !== null) {
            this.cur = this.cur.next;
            steps--;
        }
        return this.cur.url;
    }
}