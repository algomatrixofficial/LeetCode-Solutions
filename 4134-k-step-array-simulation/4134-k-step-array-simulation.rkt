#|
Brute Force

(define/contract (simulate-array nums k)
  (-> (listof exact-integer?) exact-integer? (listof exact-integer?))
  (for/fold ([a nums]) ([_ (in-range k)])
    (define v (list->vector a))
    (define n (vector-length v))
    (for/list ([i (in-range n)])
      (define x (vector-ref v i))
      (+ x
         (if (and (> i 0) (> x (vector-ref v (- i 1)))) 1 0)
         (if (and (< i (- n 1)) (<= x (vector-ref v (+ i 1)))) -1 0)))))
|#

#|
Better Approach

(define/contract (simulate-array nums k)
  (-> (listof exact-integer?) exact-integer? (listof exact-integer?))
  (define (step prev lst)
    (if (null? lst)
        '()
        (let* ([cur (car lst)]
               [rest (cdr lst)]
               [up (if (and prev (> cur prev)) 1 0)]
               [down (if (and (pair? rest) (<= cur (car rest))) 1 0)])
          (cons (- (+ cur up) down) (step cur rest)))))
  (for/fold ([a nums]) ([_ (in-range k)])
    (step #f a)))
|#

(define/contract (simulate-array nums k)
  (-> (listof exact-integer?) exact-integer? (listof exact-integer?))
  (define v (list->vector nums))
  (define n (vector-length v))
  (for ([_ (in-range k)])
    (for/fold ([prev (vector-ref v 0)]) ([i (in-range n)])
      (define cur (vector-ref v i))
      (define up (if (and (> i 0) (> cur prev)) 1 0))
      (define down (if (and (< i (- n 1)) (<= cur (vector-ref v (+ i 1)))) 1 0))
      (vector-set! v i (- (+ cur up) down))
      cur))
  (vector->list v))
