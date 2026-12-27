/*
Brute Force

var isValid = function(s) {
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
};
*/

/*
Better Approach

var isValid = function(s) {
    const stack = [];
    for (const val of s) {
        if (val === '(' || val === '[' || val === '{') stack.push(val);
        else {
            if (stack.length === 0) return false;
            const two = stack.pop() + val;
            if (two !== "()" && two !== "[]" && two !== "{}") return false;
        }
    }
    return stack.length === 0;
};
*/

var isValid = function(s) {
    if (s.length % 2 === 1) return false;
    const stack = [];
    for (const val of s) {
        if (val === '(') stack.push(')');
        else if (val === '[') stack.push(']');
        else if (val === '{') stack.push('}');
        else if (stack.length === 0 || stack.pop() !== val) return false;
    }
    return stack.length === 0;
};
