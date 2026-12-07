#|
Brute Force

(define/contract (longest-mirror-subsequence nums)
  (-> (listof exact-integer?) exact-integer?)
  (define (subsequences xs)
    (if (null? xs)
        '(())
        (let ([tails (subsequences (cdr xs))])
          (append (map (lambda (t) (cons (car xs) t)) tails) tails))))
  (for/fold ([best 0]) ([seq (subsequences nums)] #:unless (null? seq))
    (define half (quotient (length seq) 2))
    (if (= (apply + (take seq half)) (apply + (take-right seq half)))
        (max best (length seq))
        best)))
|#

#|
Better Approach

(define/contract (longest-mirror-subsequence nums)
  (-> (listof exact-integer?) exact-integer?)
  (define (reach arr)
    (for/fold ([set (set (cons 0 0))]) ([x arr])
      (set-union set (for/set ([p set] #:when (< (car p) 25)) (cons (+ (car p) 1) (+ (cdr p) x))))))
  (define (best-match left right extra)
    (for/fold ([best 1]) ([p (set-intersect left right)] #:when (> (car p) 0))
      (max best (+ (* 2 (car p)) extra))))
  (define n (length nums))
  (max
   (for/fold ([best 1]) ([b (in-range (+ n 1))])
     (max best (best-match (reach (take nums b)) (reach (drop nums b)) 0)))
   (for/fold ([best 1]) ([p (in-range n)])
     (max best (best-match (reach (take nums p)) (reach (drop nums (+ p 1))) 1)))))
|#

(define/contract (longest-mirror-subsequence nums)
  (-> (listof exact-integer?) exact-integer?)
  (define n (length nums))
  (define v (list->vector nums))
  (define (fresh) (let ([t (make-vector 26 0)]) (vector-set! t 0 (arithmetic-shift 1 500)) t))
  (define (extend row x)
    (for/vector ([k (in-range 26)])
      (if (= k 0)
          (vector-ref row 0)
          (bitwise-ior (vector-ref row k) (arithmetic-shift (vector-ref row (- k 1)) x)))))
  (define pre (make-vector (+ n 1) #f))
  (define suf (make-vector (+ n 1) #f))
  (vector-set! pre 0 (fresh))
  (vector-set! suf n (fresh))
  (for ([i (in-range n)])
    (vector-set! pre (+ i 1) (extend (vector-ref pre i) (vector-ref v i))))
  (for ([i (in-range (- n 1) -1 -1)])
    (vector-set! suf i (extend (vector-ref suf (+ i 1)) (vector-ref v i))))
  (define (best-of a b extra)
    (for/fold ([best 1]) ([k (in-range 1 26)])
      (if (zero? (bitwise-and (vector-ref a k) (vector-ref b k))) best (max best (+ (* 2 k) extra)))))
  (max
   (for/fold ([best 1]) ([b (in-range (+ n 1))])
     (max best (best-of (vector-ref pre b) (vector-ref suf b) 0)))
   (for/fold ([best 1]) ([p (in-range n)])
     (max best (best-of (vector-ref pre p) (vector-ref suf (+ p 1)) 1)))))
