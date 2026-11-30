/*
Brute Force

function calculate(s: string): number {
    let i = 0;
    const parse = (): number => {
        let res = 0, sign = 1;
        while (i < s.length) {
            const c = s[i];
            if (c >= '0' && c <= '9') {
                let num = 0;
                while (i < s.length && s[i] >= '0' && s[i] <= '9') num = num * 10 + (s.charCodeAt(i++) - 48);
                res += sign * num;
                continue;
            }
            if (c === '+') sign = 1;
            else if (c === '-') sign = -1;
            else if (c === '(') {
                i++;
                res += sign * parse();
                continue;
            } else if (c === ')') {
                i++;
                return res;
            }
            i++;
        }
        return res;
    };
    return parse();
}
*/

/*
Better Approach

function calculate(s: string): number {
    const signs: number[] = [1];
    let sign = 1, res = 0;
    for (let i = 0; i < s.length; i++) {
        const c = s[i];
        if (c === '+') sign = signs[signs.length - 1];
        else if (c === '-') sign = -signs[signs.length - 1];
        else if (c === '(') signs.push(sign);
        else if (c === ')') signs.pop();
        else if (c >= '0' && c <= '9') {
            let num = 0;
            while (i < s.length && s[i] >= '0' && s[i] <= '9') num = num * 10 + (s.charCodeAt(i++) - 48);
            i--;
            res += sign * num;
        }
    }
    return res;
}
*/

function calculate(s: string): number {
    const stack: number[] = [];
    let res = 0, sign = 1, num = 0;
    for (const c of s) {
        if (c >= '0' && c <= '9') {
            num = num * 10 + (c.charCodeAt(0) - 48);
        } else if (c === '+' || c === '-') {
            res += sign * num;
            num = 0;
            sign = c === '+' ? 1 : -1;
        } else if (c === '(') {
            stack.push(res, sign);
            res = 0;
            sign = 1;
        } else if (c === ')') {
            res += sign * num;
            num = 0;
            res *= stack.pop()!;
            res += stack.pop()!;
        }
    }
    return res + sign * num;
}
