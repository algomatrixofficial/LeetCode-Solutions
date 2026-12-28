#|
Brute Force

(define/contract (largest-rectangle-area heights)
  (-> (listof exact-integer?) exact-integer?)
  (define v (list->vector heights))
  (define n (vector-length v))
  (for/fold ([best 0]) ([i n])
    (let loop ([j i] [h 1000000000] [best best])
      (if (= j n)
          best
          (let ([h (min h (vector-ref v j))])
            (loop (+ j 1) h (max best (* h (- j i -1)))))))))
|#

#|
Better Approach

(define/contract (largest-rectangle-area heights)
  (-> (listof exact-integer?) exact-integer?)
  (define v (list->vector heights))
  (define n (vector-length v))
  (define (bounds idxs default)
    (define res (make-vector n default))
    (for/fold ([st '()]) ([i idxs])
      (define st1 (let drop ([s st]) (if (and (pair? s) (>= (vector-ref v (car s)) (vector-ref v i))) (drop (cdr s)) s)))
      (vector-set! res i (if (null? st1) default (car st1)))
      (cons i st1))
    res)
  (define left (bounds (range n) -1))
  (define right (bounds (range (- n 1) -1 -1) n))
  (for/fold ([best 0]) ([i n])
    (max best (* (vector-ref v i) (- (vector-ref right i) (vector-ref left i) 1)))))
|#

(define/contract (largest-rectangle-area heights)
  (-> (listof exact-integer?) exact-integer?)
  (define v (list->vector heights))
  (define n (vector-length v))
  (define-values (best st)
    (for/fold ([best 0] [st '()]) ([i (in-range (+ n 1))])
      (define cur (if (= i n) 0 (vector-ref v i)))
      (let pop ([best best] [st st])
        (if (and (pair? st) (>= (vector-ref v (car st)) cur))
            (let ([left (if (null? (cdr st)) -1 (cadr st))])
              (pop (max best (* (vector-ref v (car st)) (- i left 1))) (cdr st)))
            (values best (cons i st))))))
  best)
