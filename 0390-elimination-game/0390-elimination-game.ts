/*
Brute Force

function lastRemaining(n: number): number {
    let v: number[] = [];
    for (let i = 1; i <= n; i++) v.push(i);
    let left = true;
    while (v.length > 1) {
        const next: number[] = [];
        if (left) {
            for (let i = 1; i < v.length; i += 2) next.push(v[i]);
        } else {
            for (let i = v.length - 2; i >= 0; i -= 2) next.push(v[i]);
            next.reverse();
        }
        v = next;
        left = !left;
    }
    return v[0];
}
*/

/*
Better Approach

function lastRemaining(n: number): number {
    if (n === 1) return 1;
    return 2 * (Math.floor(n / 2) + 1 - lastRemaining(Math.floor(n / 2)));
}
*/

function lastRemaining(n: number): number {
    let head = 1, step = 1, remaining = n, left = true;
    while (remaining > 1) {
        if (left || remaining % 2 === 1) head += step;
        remaining = Math.floor(remaining / 2);
        step *= 2;
        left = !left;
    }
    return head;
}
