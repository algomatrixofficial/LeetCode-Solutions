#|
Brute Force

(define/contract (count-digit-one n)
  (-> exact-integer? exact-integer?)
  (for/sum ([i (in-range 1 (+ n 1))])
    (for/sum ([c (number->string i)]) (if (char=? c #\1) 1 0))))
|#

#|
Better Approach

(define/contract (count-digit-one n)
  (-> exact-integer? exact-integer?)
  (cond
    [(<= n 0) 0]
    [(< n 10) 1]
    [else
     (define p (expt 10 (- (string-length (number->string n)) 1)))
     (define first (quotient n p))
     (define rest (remainder n p))
     (+ (if (= first 1) (+ rest 1) p)
        (* first (count-digit-one (- p 1)))
        (count-digit-one rest))]))
|#

(define/contract (count-digit-one n)
  (-> exact-integer? exact-integer?)
  (let loop ([m 1] [acc 0])
    (if (> m n)
        acc
        (let ([a (quotient n m)] [b (remainder n m)])
          (loop (* m 10) (+ acc (* (quotient (+ a 8) 10) m) (if (= (remainder a 10) 1) (+ b 1) 0)))))))
