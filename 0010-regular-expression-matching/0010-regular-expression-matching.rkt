#|
Brute Force

(define/contract (is-match s p)
  (-> string? string? boolean?)
  (define m (string-length s))
  (define n (string-length p))
  (let go ([i 0] [j 0])
    (if (= j n)
        (= i m)
        (let ([first (and (< i m) (or (char=? (string-ref p j) (string-ref s i)) (char=? (string-ref p j) #\.)))])
          (if (and (< (+ j 1) n) (char=? (string-ref p (+ j 1)) #\*))
              (or (go i (+ j 2)) (and first (go (+ i 1) j)))
              (and first (go (+ i 1) (+ j 1))))))))
|#

#|
Better Approach

(define/contract (is-match s p)
  (-> string? string? boolean?)
  (define m (string-length s))
  (define n (string-length p))
  (define memo (make-hash))
  (let go ([i 0] [j 0])
    (hash-ref! memo (cons i j)
      (lambda ()
        (if (= j n)
            (= i m)
            (let ([first (and (< i m) (or (char=? (string-ref p j) (string-ref s i)) (char=? (string-ref p j) #\.)))])
              (if (and (< (+ j 1) n) (char=? (string-ref p (+ j 1)) #\*))
                  (or (go i (+ j 2)) (and first (go (+ i 1) j)))
                  (and first (go (+ i 1) (+ j 1))))))))))
|#

(define/contract (is-match s p)
  (-> string? string? boolean?)
  (define m (string-length s))
  (define n (string-length p))
  (define dp (for/vector ([i (+ m 1)]) (make-vector (+ n 2) #f)))
  (vector-set! (vector-ref dp m) n #t)
  (for* ([i (in-range m -1 -1)] [j (in-range (- n 1) -1 -1)])
    (define first (and (< i m) (or (char=? (string-ref p j) (string-ref s i)) (char=? (string-ref p j) #\.))))
    (vector-set! (vector-ref dp i) j
      (if (and (< (+ j 1) n) (char=? (string-ref p (+ j 1)) #\*))
          (or (vector-ref (vector-ref dp i) (+ j 2)) (and first (vector-ref (vector-ref dp (+ i 1)) j)))
          (and first (vector-ref (vector-ref dp (+ i 1)) (+ j 1))))))
  (vector-ref (vector-ref dp 0) 0))
