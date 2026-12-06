/*
Brute Force

function decryptMessage(s: string): string {
    const result: string[] = [];
    for (const token of s.split(' ')) {
        const [letters, key] = token.split('#');
        const shift = Number(BigInt(key) % 26n);
        const word = letters.split('');
        for (let i = 0; i < word.length; i++)
            for (let step = 0; step < shift; step++)
                word[i] = word[i] === 'a' ? 'z' : String.fromCharCode(word[i].charCodeAt(0) - 1);
        result.push(word.join(''));
    }
    return result.join(' ');
}
*/

/*
Better Approach

function decryptMessage(s: string): string {
    return s.split(' ').map(token => {
        const [letters, key] = token.split('#');
        const shift = Number(key) % 26;
        let word = '';
        for (const c of letters) word += String.fromCharCode(97 + (c.charCodeAt(0) - 97 - shift + 26) % 26);
        return word;
    }).join(' ');
}
*/

function decryptMessage(s: string): string {
    const result: string[] = [];
    const n = s.length;
    let i = 0;
    while (i < n) {
        const start = i;
        while (s[i] !== '#') i++;
        const end = i++;
        let shift = 0;
        while (i < n && s[i] !== ' ') shift = (shift * 10 + (s.charCodeAt(i++) - 48)) % 26;
        if (result.length) result.push(' ');
        for (let j = start; j < end; j++) result.push(String.fromCharCode(97 + (s.charCodeAt(j) - 97 - shift + 26) % 26));
        i++;
    }
    return result.join('');
}
