#|
Brute Force

(define/contract (maximal-square matrix)
  (-> (listof (listof char?)) exact-integer?)
  (define g (list->vector (map list->vector matrix)))
  (define m (vector-length g))
  (define n (vector-length (vector-ref g 0)))
  (define (one? i j) (char=? (vector-ref (vector-ref g i) j) #\1))
  (define (all-ones? i j k)
    (for/and ([t (+ k 1)]) (and (one? (+ i k) (+ j t)) (one? (+ i t) (+ j k)))))
  (define best
    (for*/fold ([best 0]) ([i m] [j n])
      (let loop ([k 0])
        (if (and (< (+ i k) m) (< (+ j k) n) (all-ones? i j k))
            (loop (+ k 1))
            (max best k)))))
  (* best best))
|#

#|
Better Approach

(define/contract (maximal-square matrix)
  (-> (listof (listof char?)) exact-integer?)
  (define g (list->vector (map list->vector matrix)))
  (define m (vector-length g))
  (define n (vector-length (vector-ref g 0)))
  (define dp (for/vector ([_ (+ m 1)]) (make-vector (+ n 1) 0)))
  (define (at i j) (vector-ref (vector-ref dp i) j))
  (define best
    (for*/fold ([best 0]) ([i (in-range 1 (+ m 1))] [j (in-range 1 (+ n 1))])
      (if (char=? (vector-ref (vector-ref g (- i 1)) (- j 1)) #\1)
          (let ([v (+ 1 (min (at (- i 1) j) (at i (- j 1)) (at (- i 1) (- j 1))))])
            (vector-set! (vector-ref dp i) j v)
            (max best v))
          best)))
  (* best best))
|#

(define/contract (maximal-square matrix)
  (-> (listof (listof char?)) exact-integer?)
  (define n (length (car matrix)))
  (define dp (make-vector (+ n 1) 0))
  (define best
    (for/fold ([best 0]) ([row matrix])
      (for/fold ([best best] [diag 0] #:result best) ([c row] [j (in-naturals 1)])
        (define up (vector-ref dp j))
        (define v (if (char=? c #\1) (+ 1 (min up (vector-ref dp (- j 1)) diag)) 0))
        (vector-set! dp j v)
        (values (max best v) up))))
  (* best best))
