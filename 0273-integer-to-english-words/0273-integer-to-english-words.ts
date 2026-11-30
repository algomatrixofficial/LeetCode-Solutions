/*
Brute Force

function numberToWords(num: number): string {
    const vals = [1000000000, 1000000, 1000, 100, 90, 80, 70, 60, 50, 40, 30, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1];
    const words = ["Billion", "Million", "Thousand", "Hundred", "Ninety", "Eighty", "Seventy", "Sixty", "Fifty", "Forty", "Thirty", "Twenty", "Nineteen", "Eighteen", "Seventeen", "Sixteen", "Fifteen", "Fourteen", "Thirteen", "Twelve", "Eleven", "Ten", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"];
    const go = (n: number): string => {
        for (let i = 0; i < vals.length; i++) {
            if (n >= vals[i]) {
                let res = (vals[i] >= 100 ? go(Math.floor(n / vals[i])) + " " : "") + words[i];
                if (n % vals[i]) res += " " + go(n % vals[i]);
                return res;
            }
        }
        return "";
    };
    return num === 0 ? "Zero" : go(num);
}
*/

/*
Better Approach

function numberToWords(num: number): string {
    const below20 = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"];
    const tens = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"];
    const scales: [number, string][] = [[1000000000, "Billion"], [1000000, "Million"], [1000, "Thousand"], [100, "Hundred"]];
    const helper = (n: number): string => {
        if (n === 0) return "";
        if (n < 20) return below20[n];
        if (n < 100) return tens[Math.floor(n / 10)] + (n % 10 ? " " + below20[n % 10] : "");
        for (const [v, w] of scales) {
            if (n >= v) {
                const head = v === 100 ? below20[Math.floor(n / v)] : helper(Math.floor(n / v));
                return head + " " + w + (n % v ? " " + helper(n % v) : "");
            }
        }
        return "";
    };
    return num === 0 ? "Zero" : helper(num);
}
*/

function numberToWords(num: number): string {
    if (num === 0) return "Zero";
    const below20 = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"];
    const tens = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"];
    const scales = ["", "Thousand", "Million", "Billion"];
    const parts: string[] = [];
    for (let idx = 0; num > 0; idx++, num = Math.floor(num / 1000)) {
        const chunk = num % 1000;
        if (chunk === 0) continue;
        const words: string[] = [];
        if (chunk >= 100) words.push(below20[Math.floor(chunk / 100)], "Hundred");
        const r = chunk % 100;
        if (r >= 20) {
            words.push(tens[Math.floor(r / 10)]);
            if (r % 10) words.push(below20[r % 10]);
        } else if (r > 0) {
            words.push(below20[r]);
        }
        if (idx > 0) words.push(scales[idx]);
        parts.unshift(words.join(" "));
    }
    return parts.join(" ");
}
