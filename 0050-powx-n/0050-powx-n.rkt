#|
Brute Force

(define/contract (my-pow x n)
  (-> flonum? exact-integer? flonum?)
  (if (< n 0)
      (my-pow (/ 1.0 x) (- n))
      (for/fold ([acc 1.0]) ([i (in-range n)]) (* acc x))))
|#

#|
Better Approach

(define/contract (my-pow x n)
  (-> flonum? exact-integer? flonum?)
  (cond
    [(< n 0) (/ 1.0 (my-pow x (- n)))]
    [(= n 0) 1.0]
    [else
     (define half (my-pow x (quotient n 2)))
     (if (odd? n) (* half half x) (* half half))]))
|#

(define/contract (my-pow x n)
  (-> flonum? exact-integer? flonum?)
  (define ans
    (let loop ([b x] [e (abs n)] [acc 1.0])
      (if (= e 0)
          acc
          (loop (* b b) (quotient e 2) (if (odd? e) (* acc b) acc)))))
  (if (< n 0) (/ 1.0 ans) ans))
