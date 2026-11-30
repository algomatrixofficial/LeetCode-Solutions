#|
Brute Force

(define/contract (diff-ways-to-compute expression)
  (-> string? (listof exact-integer?))
  (define res
    (for*/list ([i (in-range (string-length expression))]
                #:when (memv (string-ref expression i) '(#\+ #\- #\*))
                [a (diff-ways-to-compute (substring expression 0 i))]
                [b (diff-ways-to-compute (substring expression (+ i 1)))])
      (case (string-ref expression i)
        [(#\+) (+ a b)]
        [(#\-) (- a b)]
        [else (* a b)])))
  (if (null? res) (list (string->number expression)) res))
|#

#|
Better Approach

(define memo (make-hash))

(define/contract (diff-ways-to-compute expression)
  (-> string? (listof exact-integer?))
  (hash-ref! memo expression
    (lambda ()
      (define res
        (for*/list ([i (in-range (string-length expression))]
                    #:when (memv (string-ref expression i) '(#\+ #\- #\*))
                    [a (diff-ways-to-compute (substring expression 0 i))]
                    [b (diff-ways-to-compute (substring expression (+ i 1)))])
          (case (string-ref expression i)
            [(#\+) (+ a b)]
            [(#\-) (- a b)]
            [else (* a b)])))
      (if (null? res) (list (string->number expression)) res))))
|#

(define/contract (diff-ways-to-compute expression)
  (-> string? (listof exact-integer?))
  (define tokens (regexp-match* #px"\\d+|[-+*]" expression))
  (define nums (for/vector ([t tokens] [i (in-naturals)] #:when (even? i)) (string->number t)))
  (define ops (for/vector ([t tokens] [i (in-naturals)] #:when (odd? i)) (string-ref t 0)))
  (define n (vector-length nums))
  (define dp (for/vector ([i n]) (make-vector n '())))
  (define (get i j) (vector-ref (vector-ref dp i) j))
  (for ([i n]) (vector-set! (vector-ref dp i) i (list (vector-ref nums i))))
  (for* ([len (in-range 2 (+ n 1))] [i (in-range 0 (+ (- n len) 1))])
    (define j (+ i len -1))
    (vector-set! (vector-ref dp i) j
      (for*/list ([k (in-range i j)] [a (get i k)] [b (get (+ k 1) j)])
        (case (vector-ref ops k)
          [(#\+) (+ a b)]
          [(#\-) (- a b)]
          [else (* a b)]))))
  (get 0 (- n 1)))
