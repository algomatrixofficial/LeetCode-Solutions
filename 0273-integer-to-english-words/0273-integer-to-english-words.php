/*
Brute Force

class Solution {
    public $vals = [1000000000, 1000000, 1000, 100, 90, 80, 70, 60, 50, 40, 30, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1];
    public $words = ["Billion", "Million", "Thousand", "Hundred", "Ninety", "Eighty", "Seventy", "Sixty", "Fifty", "Forty", "Thirty", "Twenty", "Nineteen", "Eighteen", "Seventeen", "Sixteen", "Fifteen", "Fourteen", "Thirteen", "Twelve", "Eleven", "Ten", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"];

    function go($n) {
        foreach ($this->vals as $i => $v) {
            if ($n >= $v) {
                $res = ($v >= 100 ? $this->go(intdiv($n, $v)) . " " : "") . $this->words[$i];
                if ($n % $v != 0) $res .= " " . $this->go($n % $v);
                return $res;
            }
        }
        return "";
    }

    function numberToWords($num) {
        return $num == 0 ? "Zero" : $this->go($num);
    }
}
*/

/*
Better Approach

class Solution {
    public $below20 = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"];
    public $tens = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"];

    function helper($n) {
        if ($n == 0) return "";
        if ($n < 20) return $this->below20[$n];
        if ($n < 100) return $this->tens[intdiv($n, 10)] . ($n % 10 != 0 ? " " . $this->below20[$n % 10] : "");
        foreach ([[1000000000, "Billion"], [1000000, "Million"], [1000, "Thousand"], [100, "Hundred"]] as [$v, $w]) {
            if ($n >= $v) {
                $head = $v == 100 ? $this->below20[intdiv($n, $v)] : $this->helper(intdiv($n, $v));
                return $head . " " . $w . ($n % $v != 0 ? " " . $this->helper($n % $v) : "");
            }
        }
        return "";
    }

    function numberToWords($num) {
        return $num == 0 ? "Zero" : $this->helper($num);
    }
}
*/

class Solution {
    function numberToWords($num) {
        if ($num == 0) return "Zero";
        $below20 = ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"];
        $tens = ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"];
        $scales = ["", "Thousand", "Million", "Billion"];
        $parts = [];
        $idx = 0;
        while ($num > 0) {
            $chunk = $num % 1000;
            if ($chunk != 0) {
                $words = [];
                if ($chunk >= 100) {
                    $words[] = $below20[intdiv($chunk, 100)];
                    $words[] = "Hundred";
                }
                $r = $chunk % 100;
                if ($r >= 20) {
                    $words[] = $tens[intdiv($r, 10)];
                    if ($r % 10 != 0) $words[] = $below20[$r % 10];
                } elseif ($r > 0) {
                    $words[] = $below20[$r];
                }
                if ($idx > 0) $words[] = $scales[$idx];
                array_unshift($parts, implode(" ", $words));
            }
            $num = intdiv($num, 1000);
            $idx++;
        }
        return implode(" ", $parts);
    }
}
