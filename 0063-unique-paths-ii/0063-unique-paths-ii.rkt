#|
Brute Force

(define/contract (unique-paths-with-obstacles obstacleGrid)
  (-> (listof (listof exact-integer?)) exact-integer?)
  (define g (list->vector (map list->vector obstacleGrid)))
  (define m (vector-length g))
  (define n (vector-length (vector-ref g 0)))
  (define (paths i j)
    (cond
      [(or (>= i m) (>= j n)) 0]
      [(= (vector-ref (vector-ref g i) j) 1) 0]
      [(and (= i (- m 1)) (= j (- n 1))) 1]
      [else (+ (paths (+ i 1) j) (paths i (+ j 1)))]))
  (paths 0 0))
|#

#|
Better Approach

(define/contract (unique-paths-with-obstacles obstacleGrid)
  (-> (listof (listof exact-integer?)) exact-integer?)
  (define g (list->vector (map list->vector obstacleGrid)))
  (define m (vector-length g))
  (define n (vector-length (vector-ref g 0)))
  (define memo (make-hash))
  (define (paths i j)
    (cond
      [(or (>= i m) (>= j n)) 0]
      [(= (vector-ref (vector-ref g i) j) 1) 0]
      [(and (= i (- m 1)) (= j (- n 1))) 1]
      [else (hash-ref! memo (cons i j) (lambda () (+ (paths (+ i 1) j) (paths i (+ j 1)))))]))
  (paths 0 0))
|#

(define/contract (unique-paths-with-obstacles obstacleGrid)
  (-> (listof (listof exact-integer?)) exact-integer?)
  (define n (length (car obstacleGrid)))
  (define dp (make-vector n 0))
  (vector-set! dp 0 1)
  (for ([row obstacleGrid])
    (for ([cell row] [j (in-naturals)])
      (cond
        [(= cell 1) (vector-set! dp j 0)]
        [(> j 0) (vector-set! dp j (+ (vector-ref dp j) (vector-ref dp (- j 1))))])))
  (vector-ref dp (- n 1)))
