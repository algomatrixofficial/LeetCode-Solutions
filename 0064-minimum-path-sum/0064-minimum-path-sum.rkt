#|
Brute Force

(define/contract (min-path-sum grid)
  (-> (listof (listof exact-integer?)) exact-integer?)
  (define g (list->vector (map list->vector grid)))
  (define m (vector-length g))
  (define n (vector-length (vector-ref g 0)))
  (define (best i j)
    (define v (vector-ref (vector-ref g i) j))
    (cond
      [(and (= i (- m 1)) (= j (- n 1))) v]
      [(= i (- m 1)) (+ v (best i (+ j 1)))]
      [(= j (- n 1)) (+ v (best (+ i 1) j))]
      [else (+ v (min (best (+ i 1) j) (best i (+ j 1))))]))
  (best 0 0))
|#

#|
Better Approach

(define/contract (min-path-sum grid)
  (-> (listof (listof exact-integer?)) exact-integer?)
  (define g (list->vector (map list->vector grid)))
  (define m (vector-length g))
  (define n (vector-length (vector-ref g 0)))
  (define memo (make-hash))
  (define (best i j)
    (define v (vector-ref (vector-ref g i) j))
    (cond
      [(and (= i (- m 1)) (= j (- n 1))) v]
      [else
       (hash-ref! memo (cons i j)
                  (lambda ()
                    (cond
                      [(= i (- m 1)) (+ v (best i (+ j 1)))]
                      [(= j (- n 1)) (+ v (best (+ i 1) j))]
                      [else (+ v (min (best (+ i 1) j) (best i (+ j 1))))])))]))
  (best 0 0))
|#

(define/contract (min-path-sum grid)
  (-> (listof (listof exact-integer?)) exact-integer?)
  (define n (length (car grid)))
  (define inf 1000000000)
  (define dp (make-vector n inf))
  (vector-set! dp 0 0)
  (for ([row grid])
    (for ([cell row] [j (in-naturals)])
      (define from-left (if (> j 0) (vector-ref dp (- j 1)) inf))
      (vector-set! dp j (+ cell (min (vector-ref dp j) from-left)))))
  (vector-ref dp (- n 1)))
