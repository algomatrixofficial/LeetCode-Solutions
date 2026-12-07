#|
Brute Force

(define/contract (sort-array nums pre cost)
  (-> (listof exact-integer?) (listof exact-integer?) (listof exact-integer?) exact-integer?)
  (define (flip s p) (append (reverse (take s p)) (drop s p)))
  (define seen (make-hash (list (cons nums #t))))
  (let explore ([queue (list nums)])
    (unless (null? queue)
      (define new
        (for/list ([p pre] #:unless (hash-has-key? seen (flip (car queue) p)))
          (define t (flip (car queue) p))
          (hash-set! seen t #t)
          t))
      (explore (append (cdr queue) new))))
  (define goal (sort nums <))
  (cond
    [(not (hash-has-key? seen goal)) -1]
    [else
     (define dist (make-hash))
     (for ([s (hash-keys seen)]) (hash-set! dist s +inf.0))
     (hash-set! dist nums 0)
     (let relax ()
       (define changed
         (for*/fold ([ch #f]) ([s (hash-keys seen)] #:unless (equal? (hash-ref dist s) +inf.0) [k (in-range (length pre))])
           (define t (flip s (list-ref pre k)))
           (define nd (+ (hash-ref dist s) (list-ref cost k)))
           (if (< nd (hash-ref dist t))
               (begin (hash-set! dist t nd) #t)
               ch)))
       (when changed (relax)))
     (hash-ref dist goal)]))
|#

#|
Better Approach

(define/contract (sort-array nums pre cost)
  (-> (listof exact-integer?) (listof exact-integer?) (listof exact-integer?) exact-integer?)
  (define (flip s p) (append (reverse (take s p)) (drop s p)))
  (define start nums)
  (define goal (sort nums <))
  (define (merge a b)
    (cond [(null? a) b]
          [(null? b) a]
          [(<= (car (car a)) (car (car b))) (list (car a) (cons b (cadr a)))]
          [else (list (car b) (cons a (cadr b)))]))
  (define (merge-pairs hs)
    (cond [(null? hs) '()]
          [(null? (cdr hs)) (car hs)]
          [else (merge (merge (car hs) (cadr hs)) (merge-pairs (cddr hs)))]))
  (define dist (make-hash (list (cons start 0))))
  (let loop ([heap (list (cons 0 start) '())])
    (if (null? heap)
        -1
        (let* ([top (car heap)] [d (car top)] [s (cdr top)] [rest (merge-pairs (cadr heap))])
          (cond
            [(equal? s goal) d]
            [(> d (hash-ref dist s)) (loop rest)]
            [else
             (loop (for/fold ([h rest]) ([p pre] [c cost])
                     (define t (flip s p))
                     (define nd (+ d c))
                     (if (< nd (hash-ref dist t +inf.0))
                         (begin (hash-set! dist t nd) (merge h (list (cons nd t) '())))
                         h)))])))))
|#

(define/contract (sort-array nums pre cost)
  (-> (listof exact-integer?) (listof exact-integer?) (listof exact-integer?) exact-integer?)
  (define (flip s p)
    (define low (bitwise-and s (- (arithmetic-shift 1 (* 3 p)) 1)))
    (for/fold ([res (bitwise-xor s low)]) ([i (in-range p)])
      (bitwise-ior res (arithmetic-shift (bitwise-and (arithmetic-shift low (* -3 i)) 7) (* 3 (- p 1 i))))))
  (define start (for/fold ([acc 0]) ([v nums] [i (in-naturals)]) (bitwise-ior acc (arithmetic-shift v (* 3 i)))))
  (define goal (for/fold ([acc 0]) ([i (in-range (length nums))]) (bitwise-ior acc (arithmetic-shift i (* 3 i)))))
  (define (merge a b)
    (cond [(null? a) b]
          [(null? b) a]
          [(<= (car (car a)) (car (car b))) (list (car a) (cons b (cadr a)))]
          [else (list (car b) (cons a (cadr b)))]))
  (define (merge-pairs hs)
    (cond [(null? hs) '()]
          [(null? (cdr hs)) (car hs)]
          [else (merge (merge (car hs) (cadr hs)) (merge-pairs (cddr hs)))]))
  (define dist (make-hash (list (cons start 0))))
  (let loop ([heap (list (cons 0 start) '())])
    (if (null? heap)
        -1
        (let* ([top (car heap)] [d (car top)] [s (cdr top)] [rest (merge-pairs (cadr heap))])
          (cond
            [(= s goal) d]
            [(> d (hash-ref dist s)) (loop rest)]
            [else
             (loop (for/fold ([h rest]) ([p pre] [c cost])
                     (define t (flip s p))
                     (define nd (+ d c))
                     (if (< nd (hash-ref dist t +inf.0))
                         (begin (hash-set! dist t nd) (merge h (list (cons nd t) '())))
                         h)))])))))
