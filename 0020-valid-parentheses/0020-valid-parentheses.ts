/*
Brute Force

function isValid(s: string): boolean {
    let found = true;
    while (found) {
        found = false;
        for (let i = 0; i + 1 < s.length; i++) {
            const two = s[i] + s[i + 1];
            if (two === "()" || two === "[]" || two === "{}") {
                s = s.slice(0, i) + s.slice(i + 2);
                found = true;
                break;
            }
        }
    }
    return s.length === 0;
}
*/

/*
Better Approach

function isValid(s: string): boolean {
    const stack: string[] = [];
    for (const val of s) {
        if (val === '(' || val === '[' || val === '{') stack.push(val);
        else {
            if (stack.length === 0) return false;
            const two = stack.pop() + val;
            if (two !== "()" && two !== "[]" && two !== "{}") return false;
        }
    }
    return stack.length === 0;
}
*/

function isValid(s: string): boolean {
    if (s.length % 2 === 1) return false;
    const stack: string[] = [];
    for (const val of s) {
        if (val === '(') stack.push(')');
        else if (val === '[') stack.push(']');
        else if (val === '{') stack.push('}');
        else if (stack.length === 0 || stack.pop() !== val) return false;
    }
    return stack.length === 0;
}
