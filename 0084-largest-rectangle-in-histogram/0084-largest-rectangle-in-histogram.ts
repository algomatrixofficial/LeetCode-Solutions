/*
Brute Force

function largestRectangleArea(heights: number[]): number {
    const n = heights.length;
    let best = 0;
    for (let i = 0; i < n; i++) {
        let h = Infinity;
        for (let j = i; j < n; j++) {
            h = Math.min(h, heights[j]);
            best = Math.max(best, h * (j - i + 1));
        }
    }
    return best;
}
*/

/*
Better Approach

function largestRectangleArea(heights: number[]): number {
    const n = heights.length;
    const left: number[] = new Array(n), right: number[] = new Array(n);
    let st: number[] = [];
    for (let i = 0; i < n; i++) {
        while (st.length && heights[st[st.length - 1]] >= heights[i]) st.pop();
        left[i] = st.length ? st[st.length - 1] : -1;
        st.push(i);
    }
    st = [];
    for (let i = n - 1; i >= 0; i--) {
        while (st.length && heights[st[st.length - 1]] >= heights[i]) st.pop();
        right[i] = st.length ? st[st.length - 1] : n;
        st.push(i);
    }
    let best = 0;
    for (let i = 0; i < n; i++) best = Math.max(best, heights[i] * (right[i] - left[i] - 1));
    return best;
}
*/

function largestRectangleArea(heights: number[]): number {
    const n = heights.length, st: number[] = [];
    let best = 0;
    for (let i = 0; i <= n; i++) {
        const cur = i === n ? 0 : heights[i];
        while (st.length && heights[st[st.length - 1]] >= cur) {
            const h = heights[st.pop()!];
            const left = st.length ? st[st.length - 1] : -1;
            best = Math.max(best, h * (i - left - 1));
        }
        st.push(i);
    }
    return best;
}
