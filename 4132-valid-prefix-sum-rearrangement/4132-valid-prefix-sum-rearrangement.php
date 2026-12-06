/*
Brute Force

class Solution {
    var $order = [];
    var $used = [];

    function build($nums, $sum, $k) {
        if (count($this->order) == count($nums)) return true;
        for ($i = 0; $i < count($nums); $i++) {
            if ($this->used[$i] || $sum + $nums[$i] == $k) continue;
            $this->used[$i] = true;
            $this->order[] = $nums[$i];
            if ($this->build($nums, $sum + $nums[$i], $k)) return true;
            array_pop($this->order);
            $this->used[$i] = false;
        }
        return false;
    }

    function rearrangeArray($nums, $k) {
        $this->used = array_fill(0, count($nums), false);
        $this->order = [];
        return $this->build($nums, 0, $k) ? $this->order : [];
    }
}
*/

/*
Better Approach

class Solution {
    function valid($a, $k) {
        $sum = 0;
        foreach ($a as $x) {
            $sum += $x;
            if ($sum == $k) return false;
        }
        return true;
    }

    function rearrangeArray($nums, $k) {
        $a = $nums;
        sort($a);
        if ($this->valid($a, $k)) return $a;
        $n = count($a);
        for ($i = 0; $i < $n; $i++)
            for ($j = $i + 1; $j < $n; $j++) {
                [$a[$i], $a[$j]] = [$a[$j], $a[$i]];
                if ($this->valid($a, $k)) return $a;
                [$a[$i], $a[$j]] = [$a[$j], $a[$i]];
            }
        for ($j = 0; $j < $n; $j++) {
            $b = $a;
            $v = array_splice($b, $j, 1);
            $b[] = $v[0];
            if ($this->valid($b, $k)) return $b;
        }
        return [];
    }
}
*/

class Solution {
    function rearrangeArray($nums, $k) {
        $a = $nums;
        sort($a);
        $n = count($a);
        if (array_sum($a) == $k) return [];
        $sum = 0;
        for ($i = 0; $i < $n; $i++) {
            $sum += $a[$i];
            if ($sum > $k) break;
            if ($sum < $k) continue;
            for ($j = $i + 1; $j < $n; $j++)
                if ($a[$j] != $a[$i]) {
                    [$a[$i], $a[$j]] = [$a[$j], $a[$i]];
                    return $a;
                }
            for ($j = 0; $j < $i; $j++)
                if ($a[$j] != $a[$i]) {
                    $v = array_splice($a, $j, 1);
                    $a[] = $v[0];
                    return $a;
                }
            return [];
        }
        return $a;
    }
}
