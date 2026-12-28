#|
Brute Force

(define/contract (get-permutation n k)
  (-> exact-integer? exact-integer? string?)
  (define a (list->vector (range 1 (+ n 1))))
  (define (swap! i j) (let ([t (vector-ref a i)]) (vector-set! a i (vector-ref a j)) (vector-set! a j t)))
  (for ([_ (in-range 1 k)])
    (define i (let loop ([i (- n 2)]) (if (>= (vector-ref a i) (vector-ref a (+ i 1))) (loop (- i 1)) i)))
    (define j (let loop ([j (- n 1)]) (if (<= (vector-ref a j) (vector-ref a i)) (loop (- j 1)) j)))
    (swap! i j)
    (let loop ([l (+ i 1)] [r (- n 1)])
      (when (< l r) (swap! l r) (loop (+ l 1) (- r 1)))))
  (apply string-append (map number->string (vector->list a))))
|#

#|
Better Approach

(define/contract (get-permutation n k)
  (-> exact-integer? exact-integer? string?)
  (define count 0)
  (define result "")
  (define (dfs path avail)
    (cond [(null? avail)
           (set! count (+ count 1))
           (when (= count k) (set! result path))
           (= count k)]
          [else
           (for/or ([d avail])
             (dfs (string-append path (number->string d)) (remove d avail)))]))
  (dfs "" (range 1 (+ n 1)))
  result)
|#

(define/contract (get-permutation n k)
  (-> exact-integer? exact-integer? string?)
  (define (fact m) (if (= m 0) 1 (* m (fact (- m 1)))))
  (let loop ([i n] [rem (- k 1)] [digits (range 1 (+ n 1))] [acc ""])
    (if (= i 0)
        acc
        (let* ([f (fact (- i 1))]
               [idx (quotient rem f)]
               [d (list-ref digits idx)])
          (loop (- i 1) (remainder rem f) (remove d digits) (string-append acc (number->string d)))))))
