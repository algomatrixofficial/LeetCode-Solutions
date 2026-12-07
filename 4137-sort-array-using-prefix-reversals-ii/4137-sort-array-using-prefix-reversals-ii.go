/*
Brute Force

func flipState(s, p int) int {
    low := s & ((1 << (3 * p)) - 1)
    res := s ^ low
    for i := 0; i < p; i++ {
        res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i))
    }
    return res
}

func sortArray(nums []int, pre []int, cost []int) int {
    start, goal := 0, 0
    for i, v := range nums {
        start |= v << (3 * i)
        goal |= i << (3 * i)
    }
    states := []int{start}
    dist := map[int]int64{start: math.MaxInt64}
    for idx := 0; idx < len(states); idx++ {
        for _, p := range pre {
            t := flipState(states[idx], p)
            if _, ok := dist[t]; !ok {
                dist[t] = math.MaxInt64
                states = append(states, t)
            }
        }
    }
    if _, ok := dist[goal]; !ok {
        return -1
    }
    dist[start] = 0
    for changed := true; changed; {
        changed = false
        for _, s := range states {
            if dist[s] == math.MaxInt64 {
                continue
            }
            for k, p := range pre {
                t := flipState(s, p)
                if dist[s]+int64(cost[k]) < dist[t] {
                    dist[t] = dist[s] + int64(cost[k])
                    changed = true
                }
            }
        }
    }
    return int(dist[goal])
}
*/

/*
Better Approach

type Item struct {
    d int64
    s string
}

type MinHeap []Item

func (h MinHeap) Len() int            { return len(h) }
func (h MinHeap) Less(i, j int) bool  { return h[i].d < h[j].d }
func (h MinHeap) Swap(i, j int)       { h[i], h[j] = h[j], h[i] }
func (h *MinHeap) Push(x interface{}) { *h = append(*h, x.(Item)) }
func (h *MinHeap) Pop() interface{} {
    old := *h
    it := old[len(old)-1]
    *h = old[:len(old)-1]
    return it
}

func sortArray(nums []int, pre []int, cost []int) int {
    toKey := func(a []int) string {
        b := make([]byte, len(a))
        for i, v := range a {
            b[i] = byte('0' + v)
        }
        return string(b)
    }
    sorted := append([]int{}, nums...)
    sort.Ints(sorted)
    start, goal := toKey(nums), toKey(sorted)
    dist := map[string]int64{start: 0}
    h := &MinHeap{{0, start}}
    for h.Len() > 0 {
        it := heap.Pop(h).(Item)
        if it.s == goal {
            return int(it.d)
        }
        if it.d > dist[it.s] {
            continue
        }
        for k, p := range pre {
            b := []byte(it.s)
            for i, j := 0, p-1; i < j; i, j = i+1, j-1 {
                b[i], b[j] = b[j], b[i]
            }
            t := string(b)
            nd := it.d + int64(cost[k])
            if old, ok := dist[t]; !ok || nd < old {
                dist[t] = nd
                heap.Push(h, Item{nd, t})
            }
        }
    }
    return -1
}
*/

type Item struct {
    d int64
    s int
}

type MinHeap []Item

func (h MinHeap) Len() int            { return len(h) }
func (h MinHeap) Less(i, j int) bool  { return h[i].d < h[j].d }
func (h MinHeap) Swap(i, j int)       { h[i], h[j] = h[j], h[i] }
func (h *MinHeap) Push(x interface{}) { *h = append(*h, x.(Item)) }
func (h *MinHeap) Pop() interface{} {
    old := *h
    it := old[len(old)-1]
    *h = old[:len(old)-1]
    return it
}

func flipState(s, p int) int {
    low := s & ((1 << (3 * p)) - 1)
    res := s ^ low
    for i := 0; i < p; i++ {
        res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i))
    }
    return res
}

func sortArray(nums []int, pre []int, cost []int) int {
    start, goal := 0, 0
    for i, v := range nums {
        start |= v << (3 * i)
        goal |= i << (3 * i)
    }
    dist := map[int]int64{start: 0}
    h := &MinHeap{{0, start}}
    for h.Len() > 0 {
        it := heap.Pop(h).(Item)
        if it.s == goal {
            return int(it.d)
        }
        if it.d > dist[it.s] {
            continue
        }
        for k, p := range pre {
            t := flipState(it.s, p)
            nd := it.d + int64(cost[k])
            if old, ok := dist[t]; !ok || nd < old {
                dist[t] = nd
                heap.Push(h, Item{nd, t})
            }
        }
    }
    return -1
}
