#|
Brute Force

(define/contract (is-power-of-two n)
  (-> exact-integer? boolean?)
  (and (> n 0)
       (let loop ([x n]) (if (even? x) (loop (quotient x 2)) (= x 1)))))
|#

#|
Better Approach

(define/contract (is-power-of-two n)
  (-> exact-integer? boolean?)
  (cond
    [(<= n 0) #f]
    [(= n 1) #t]
    [else (and (even? n) (is-power-of-two (quotient n 2)))]))
|#

(define/contract (is-power-of-two n)
  (-> exact-integer? boolean?)
  (and (> n 0) (= (bitwise-and n (- n 1)) 0)))
