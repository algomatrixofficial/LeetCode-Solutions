/*
Brute Force

class Solution {
    function sortArray($nums, $pre, $cost) {
        $sorted = $nums;
        sort($sorted);
        $goal = implode(",", $sorted);
        $start = implode(",", $nums);
        $dist = [$start => INF];
        $states = [$start];
        for ($idx = 0; $idx < count($states); $idx++) {
            $s = explode(",", $states[$idx]);
            foreach ($pre as $p) {
                $t = implode(",", array_merge(array_reverse(array_slice($s, 0, $p)), array_slice($s, $p)));
                if (!isset($dist[$t])) {
                    $dist[$t] = INF;
                    $states[] = $t;
                }
            }
        }
        if (!isset($dist[$goal])) return -1;
        $dist[$start] = 0;
        $changed = true;
        while ($changed) {
            $changed = false;
            foreach ($states as $key) {
                if ($dist[$key] === INF) continue;
                $s = explode(",", $key);
                foreach ($pre as $k => $p) {
                    $t = implode(",", array_merge(array_reverse(array_slice($s, 0, $p)), array_slice($s, $p)));
                    if ($dist[$key] + $cost[$k] < $dist[$t]) {
                        $dist[$t] = $dist[$key] + $cost[$k];
                        $changed = true;
                    }
                }
            }
        }
        return $dist[$goal];
    }
}
*/

/*
Better Approach

class Solution {
    function sortArray($nums, $pre, $cost) {
        $sorted = $nums;
        sort($sorted);
        $goal = implode(",", $sorted);
        $start = implode(",", $nums);
        $dist = [$start => 0];
        $pq = new SplPriorityQueue();
        $pq->setExtractFlags(SplPriorityQueue::EXTR_BOTH);
        $pq->insert($start, 0);
        while (!$pq->isEmpty()) {
            $top = $pq->extract();
            $d = -$top['priority'];
            $key = $top['data'];
            if ($key === $goal) return $d;
            if ($d > $dist[$key]) continue;
            $s = explode(",", $key);
            foreach ($pre as $k => $p) {
                $t = implode(",", array_merge(array_reverse(array_slice($s, 0, $p)), array_slice($s, $p)));
                $nd = $d + $cost[$k];
                if (!isset($dist[$t]) || $nd < $dist[$t]) {
                    $dist[$t] = $nd;
                    $pq->insert($t, -$nd);
                }
            }
        }
        return -1;
    }
}
*/

class Solution {
    function flip($s, $p) {
        $low = $s & ((1 << (3 * $p)) - 1);
        $res = $s ^ $low;
        for ($i = 0; $i < $p; $i++) $res |= (($low >> (3 * $i)) & 7) << (3 * ($p - 1 - $i));
        return $res;
    }

    function sortArray($nums, $pre, $cost) {
        $start = 0;
        $goal = 0;
        foreach ($nums as $i => $v) {
            $start |= $v << (3 * $i);
            $goal |= $i << (3 * $i);
        }
        $dist = [$start => 0];
        $pq = new SplPriorityQueue();
        $pq->setExtractFlags(SplPriorityQueue::EXTR_BOTH);
        $pq->insert($start, 0);
        while (!$pq->isEmpty()) {
            $top = $pq->extract();
            $d = -$top['priority'];
            $s = $top['data'];
            if ($s == $goal) return $d;
            if ($d > $dist[$s]) continue;
            foreach ($pre as $k => $p) {
                $t = $this->flip($s, $p);
                $nd = $d + $cost[$k];
                if (!isset($dist[$t]) || $nd < $dist[$t]) {
                    $dist[$t] = $nd;
                    $pq->insert($t, -$nd);
                }
            }
        }
        return -1;
    }
}
