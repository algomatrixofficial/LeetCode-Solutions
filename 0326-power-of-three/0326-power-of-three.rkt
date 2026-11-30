#|
Brute Force

(define/contract (is-power-of-three n)
  (-> exact-integer? boolean?)
  (and (> n 0)
       (let loop ([x n]) (if (zero? (remainder x 3)) (loop (quotient x 3)) (= x 1)))))
|#

#|
Better Approach

(define/contract (is-power-of-three n)
  (-> exact-integer? boolean?)
  (cond
    [(<= n 0) #f]
    [(= n 1) #t]
    [else (and (zero? (remainder n 3)) (is-power-of-three (quotient n 3)))]))
|#

(define/contract (is-power-of-three n)
  (-> exact-integer? boolean?)
  (and (> n 0) (zero? (remainder 1162261467 n))))
