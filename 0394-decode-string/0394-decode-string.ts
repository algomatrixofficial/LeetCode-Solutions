/*
Brute Force

function decodeString(s: string): string {
    while (s.includes(']')) {
        const close = s.indexOf(']');
        const open = s.lastIndexOf('[', close);
        let start = open;
        while (start > 0 && s[start - 1] >= '0' && s[start - 1] <= '9') start--;
        const k = parseInt(s.slice(start, open));
        s = s.slice(0, start) + s.slice(open + 1, close).repeat(k) + s.slice(close + 1);
    }
    return s;
}
*/

/*
Better Approach

function decodeString(s: string): string {
    let i = 0;
    const decode = (): string => {
        let res = '';
        while (i < s.length && s[i] !== ']') {
            if (s[i] >= '0' && s[i] <= '9') {
                let k = 0;
                while (s[i] >= '0' && s[i] <= '9') k = k * 10 + (s.charCodeAt(i++) - 48);
                i++;
                const inner = decode();
                i++;
                res += inner.repeat(k);
            } else {
                res += s[i++];
            }
        }
        return res;
    };
    return decode();
}
*/

function decodeString(s: string): string {
    const stack: [string, number][] = [];
    let cur = '', k = 0;
    for (const c of s) {
        if (c >= '0' && c <= '9') {
            k = k * 10 + (c.charCodeAt(0) - 48);
        } else if (c === '[') {
            stack.push([cur, k]);
            cur = '';
            k = 0;
        } else if (c === ']') {
            const [prev, times] = stack.pop()!;
            cur = prev + cur.repeat(times);
        } else {
            cur += c;
        }
    }
    return cur;
}
