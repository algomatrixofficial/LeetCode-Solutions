#|
Brute Force

(define/contract (min-falling-path-sum matrix)
  (-> (listof (listof exact-integer?)) exact-integer?)
  (define g (list->vector (map list->vector matrix)))
  (define n (vector-length g))
  (define (fall i j)
    (cond
      [(or (< j 0) (>= j n)) +inf.0]
      [(= i (- n 1)) (vector-ref (vector-ref g i) j)]
      [else (+ (vector-ref (vector-ref g i) j)
               (min (fall (+ i 1) (- j 1)) (fall (+ i 1) j) (fall (+ i 1) (+ j 1))))]))
  (exact-round (for/fold ([best +inf.0]) ([j n]) (min best (fall 0 j)))))
|#

#|
Better Approach

(define/contract (min-falling-path-sum matrix)
  (-> (listof (listof exact-integer?)) exact-integer?)
  (define g (list->vector (map list->vector matrix)))
  (define n (vector-length g))
  (define memo (make-hash))
  (define (fall i j)
    (cond
      [(or (< j 0) (>= j n)) +inf.0]
      [(= i (- n 1)) (vector-ref (vector-ref g i) j)]
      [else
       (hash-ref! memo (cons i j)
                  (lambda ()
                    (+ (vector-ref (vector-ref g i) j)
                       (min (fall (+ i 1) (- j 1)) (fall (+ i 1) j) (fall (+ i 1) (+ j 1))))))]))
  (exact-round (for/fold ([best +inf.0]) ([j n]) (min best (fall 0 j)))))
|#

(define/contract (min-falling-path-sum matrix)
  (-> (listof (listof exact-integer?)) exact-integer?)
  (define n (length matrix))
  (define dp
    (for/fold ([dp (list->vector (car matrix))]) ([row (cdr matrix)])
      (for/vector #:length n ([v row] [j (in-naturals)])
        (define best (vector-ref dp j))
        (define b1 (if (> j 0) (min best (vector-ref dp (- j 1))) best))
        (define b2 (if (< j (- n 1)) (min b1 (vector-ref dp (+ j 1))) b1))
        (+ v b2))))
  (for/fold ([best (vector-ref dp 0)]) ([v dp]) (min best v)))
