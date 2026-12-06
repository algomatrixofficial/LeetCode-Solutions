/*
Brute Force

class Solution {
    function decryptMessage($s) {
        $words = [];
        foreach (explode(" ", $s) as $token) {
            [$letters, $key] = explode("#", $token);
            $key = intval($key) % 26;
            for ($i = 0; $i < strlen($letters); $i++)
                for ($step = 0; $step < $key; $step++)
                    $letters[$i] = $letters[$i] === 'a' ? 'z' : chr(ord($letters[$i]) - 1);
            $words[] = $letters;
        }
        return implode(" ", $words);
    }
}
*/

/*
Better Approach

class Solution {
    function decryptMessage($s) {
        $words = [];
        foreach (explode(" ", $s) as $token) {
            [$letters, $key] = explode("#", $token);
            $shift = intval($key) % 26;
            $word = "";
            foreach (str_split($letters) as $c) $word .= chr(97 + (ord($c) - 97 - $shift + 26) % 26);
            $words[] = $word;
        }
        return implode(" ", $words);
    }
}
*/

class Solution {
    function decryptMessage($s) {
        $result = "";
        $n = strlen($s);
        $i = 0;
        while ($i < $n) {
            $start = $i;
            while ($s[$i] !== '#') $i++;
            $end = $i++;
            $shift = 0;
            while ($i < $n && $s[$i] !== ' ') $shift = ($shift * 10 + ord($s[$i++]) - 48) % 26;
            if ($result !== "") $result .= ' ';
            for ($j = $start; $j < $end; $j++) $result .= chr(97 + (ord($s[$j]) - 97 - $shift + 26) % 26);
            $i++;
        }
        return $result;
    }
}
