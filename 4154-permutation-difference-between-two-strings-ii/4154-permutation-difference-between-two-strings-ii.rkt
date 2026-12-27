#|
Brute Force

(define/contract (find-permutation-difference s t)
  (-> string? string? exact-integer?)
  (define n (string-length s))
  (define used (make-vector n #f))
  (for/sum ([i n])
    (define j
      (for/first ([j n] #:when (and (not (vector-ref used j)) (char=? (string-ref t j) (string-ref s i))))
        j))
    (vector-set! used j #t)
    (abs (- i j))))
|#

(define/contract (find-permutation-difference s t)
  (-> string? string? exact-integer?)
  (define n (string-length s))
  (define pos (make-vector 26 '()))
  (for ([j (in-range (- n 1) -1 -1)])
    (define c (- (char->integer (string-ref t j)) 97))
    (vector-set! pos c (cons j (vector-ref pos c))))
  (for/sum ([i n])
    (define c (- (char->integer (string-ref s i)) 97))
    (define lst (vector-ref pos c))
    (vector-set! pos c (cdr lst))
    (abs (- i (car lst)))))
