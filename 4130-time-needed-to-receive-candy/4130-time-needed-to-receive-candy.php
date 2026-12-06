/*
Brute Force

class Solution {
    function candyDistribution($numAdults, $numChildren) {
        $adults = array_fill(0, $numAdults, 0);
        $children = $numChildren > 0 ? array_fill(0, $numChildren, 0) : [];
        $children[] = 1;
        for ($t = 0;; $t += 5) {
            $forKids = 8;
            $forAdults = 4;
            if (count($children) < $forKids) $forAdults += $forKids - count($children);
            if (count($adults) < $forAdults) $forKids += $forAdults - count($adults);
            for ($i = 0; $i < $forAdults && count($adults) > 0; $i++) array_shift($adults);
            for ($i = 0; $i < $forKids && count($children) > 0; $i++) {
                if (array_shift($children) == 1) return $t;
            }
        }
    }
}
*/

/*
Better Approach

class Solution {
    function candyDistribution($numAdults, $numChildren) {
        $adults = $numAdults;
        $kids = $numChildren + 1;
        for ($t = 0;; $t += 5) {
            $kidsGet = min($kids, 8 + max(0, 4 - $adults));
            $adultsGet = min($adults, 4 + max(0, 8 - $kids));
            if ($kidsGet >= $kids) return $t;
            $kids -= $kidsGet;
            $adults -= $adultsGet;
        }
    }
}
*/

class Solution {
    function candyDistribution($numAdults, $numChildren) {
        $kids = $numChildren + 1;
        $bags = min(intdiv($kids + 7, 8), intdiv($kids + $numAdults + 11, 12));
        return 5 * ($bags - 1);
    }
}
