#|
Brute Force

(define/contract (is-match s p)
  (-> string? string? boolean?)
  (define m (string-length s))
  (define n (string-length p))
  (let go ([i 0] [j 0])
    (cond
      [(= j n) (= i m)]
      [(char=? (string-ref p j) #\*) (or (go i (+ j 1)) (and (< i m) (go (+ i 1) j)))]
      [else (and (< i m)
                 (or (char=? (string-ref p j) #\?) (char=? (string-ref p j) (string-ref s i)))
                 (go (+ i 1) (+ j 1)))])))
|#

#|
Better Approach

(define/contract (is-match s p)
  (-> string? string? boolean?)
  (define m (string-length s))
  (define n (string-length p))
  (define dp (for/vector ([i (+ m 1)]) (make-vector (+ n 1) #f)))
  (define (get i j) (vector-ref (vector-ref dp i) j))
  (define (put! i j v) (vector-set! (vector-ref dp i) j v))
  (put! 0 0 #t)
  (for ([j (in-range 1 (+ n 1))])
    (put! 0 j (and (get 0 (- j 1)) (char=? (string-ref p (- j 1)) #\*))))
  (for* ([i (in-range 1 (+ m 1))] [j (in-range 1 (+ n 1))])
    (define c (string-ref p (- j 1)))
    (put! i j (if (char=? c #\*)
                  (or (get i (- j 1)) (get (- i 1) j))
                  (and (get (- i 1) (- j 1)) (or (char=? c #\?) (char=? c (string-ref s (- i 1))))))))
  (get m n))
|#

(define/contract (is-match s p)
  (-> string? string? boolean?)
  (define m (string-length s))
  (define n (string-length p))
  (let loop ([i 0] [j 0] [star -1] [mark 0])
    (cond
      [(= i m)
       (let skip ([j j])
         (cond [(= j n) #t] [(char=? (string-ref p j) #\*) (skip (+ j 1))] [else #f]))]
      [(and (< j n) (or (char=? (string-ref p j) #\?) (char=? (string-ref p j) (string-ref s i))))
       (loop (+ i 1) (+ j 1) star mark)]
      [(and (< j n) (char=? (string-ref p j) #\*)) (loop i (+ j 1) j i)]
      [(not (= star -1)) (loop (+ mark 1) (+ star 1) star (+ mark 1))]
      [else #f])))
