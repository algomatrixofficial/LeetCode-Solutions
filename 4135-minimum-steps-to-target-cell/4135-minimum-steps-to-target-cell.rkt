#|
Brute Force

(define/contract (min-steps-to-target grid target)
  (-> (listof (listof exact-integer?)) (listof exact-integer?) exact-integer?)
  (define g (for/vector ([row grid]) (list->vector row)))
  (define m (vector-length g))
  (define n (vector-length (vector-ref g 0)))
  (define goal (+ (* (car target) n) (cadr target)))
  (define (bfs start)
    (define dist (make-hash (list (cons start 1))))
    (let loop ([queue (list start)])
      (cond
        [(null? queue) -1]
        [(= (car queue) goal) (hash-ref dist goal)]
        [else
         (define cur (car queue))
         (define r (quotient cur n))
         (define c (remainder cur n))
         (define v (vector-ref (vector-ref g r) c))
         (define next
           (for/list ([d (in-range 4)] [dr '(-1 0 1 0)] [dc '(0 1 0 -1)]
                      #:when (let ([nr (+ r dr)] [nc (+ c dc)])
                               (and (bitwise-bit-set? v d) (>= nr 0) (< nr m) (>= nc 0) (< nc n)
                                    (not (hash-has-key? dist (+ (* nr n) nc))))))
             (define id (+ (* (+ r dr) n) (+ c dc)))
             (hash-set! dist id (+ (hash-ref dist cur) 1))
             id))
         (loop (append (cdr queue) next))])))
  (define results
    (for*/list ([r (in-range m)] [c (in-range n)]
                #:when (let ([v (vector-ref (vector-ref g r) c)])
                         (or (and (= r 0) (bitwise-bit-set? v 0)) (and (= c (- n 1)) (bitwise-bit-set? v 1))
                             (and (= r (- m 1)) (bitwise-bit-set? v 2)) (and (= c 0) (bitwise-bit-set? v 3)))))
      (bfs (+ (* r n) c))))
  (define found (filter (lambda (x) (not (= x -1))) results))
  (if (null? found) -1 (apply min found)))
|#

#|
Better Approach

(define/contract (min-steps-to-target grid target)
  (-> (listof (listof exact-integer?)) (listof exact-integer?) exact-integer?)
  (define g (for/vector ([row grid]) (list->vector row)))
  (define m (vector-length g))
  (define n (vector-length (vector-ref g 0)))
  (define dist (make-vector (* m n) -1))
  (define q (make-vector (* m n) 0))
  (define start (+ (* (car target) n) (cadr target)))
  (vector-set! dist start 0)
  (vector-set! q 0 start)
  (define tail 1)
  (for ([head (in-naturals)] #:break (>= head tail))
    (define cur (vector-ref q head))
    (define r (quotient cur n))
    (define c (remainder cur n))
    (define v (vector-ref (vector-ref g r) c))
    (for ([d (in-range 4)] [dr '(-1 0 1 0)] [dc '(0 1 0 -1)])
      (define nr (+ r dr))
      (define nc (+ c dc))
      (when (and (bitwise-bit-set? v d) (>= nr 0) (< nr m) (>= nc 0) (< nc n)
                 (= (vector-ref dist (+ (* nr n) nc)) -1))
        (vector-set! dist (+ (* nr n) nc) (+ (vector-ref dist cur) 1))
        (vector-set! q tail (+ (* nr n) nc))
        (set! tail (+ tail 1)))))
  (for*/fold ([best -1]) ([r (in-range m)] [c (in-range n)])
    (define v (vector-ref (vector-ref g r) c))
    (define d (vector-ref dist (+ (* r n) c)))
    (if (and (or (and (= r 0) (bitwise-bit-set? v 0)) (and (= c (- n 1)) (bitwise-bit-set? v 1))
                 (and (= r (- m 1)) (bitwise-bit-set? v 2)) (and (= c 0) (bitwise-bit-set? v 3)))
             (not (= d -1))
             (or (= best -1) (< (+ d 1) best)))
        (+ d 1)
        best)))
|#

(define/contract (min-steps-to-target grid target)
  (-> (listof (listof exact-integer?)) (listof exact-integer?) exact-integer?)
  (define g (for/vector ([row grid]) (list->vector row)))
  (define m (vector-length g))
  (define n (vector-length (vector-ref g 0)))
  (define dist (make-vector (* m n) -1))
  (define q (make-vector (* m n) 0))
  (define tail 0)
  (for* ([r (in-range m)] [c (in-range n)])
    (define v (vector-ref (vector-ref g r) c))
    (when (or (and (= r 0) (bitwise-bit-set? v 0)) (and (= c (- n 1)) (bitwise-bit-set? v 1))
              (and (= r (- m 1)) (bitwise-bit-set? v 2)) (and (= c 0) (bitwise-bit-set? v 3)))
      (vector-set! dist (+ (* r n) c) 1)
      (vector-set! q tail (+ (* r n) c))
      (set! tail (+ tail 1))))
  (define goal (+ (* (car target) n) (cadr target)))
  (let loop ([head 0])
    (cond
      [(>= head tail) -1]
      [(= (vector-ref q head) goal) (vector-ref dist goal)]
      [else
       (define cur (vector-ref q head))
       (define r (quotient cur n))
       (define c (remainder cur n))
       (define v (vector-ref (vector-ref g r) c))
       (for ([d (in-range 4)] [dr '(-1 0 1 0)] [dc '(0 1 0 -1)])
         (define nr (+ r dr))
         (define nc (+ c dc))
         (when (and (bitwise-bit-set? v d) (>= nr 0) (< nr m) (>= nc 0) (< nc n)
                    (= (vector-ref dist (+ (* nr n) nc)) -1))
           (vector-set! dist (+ (* nr n) nc) (+ (vector-ref dist cur) 1))
           (vector-set! q tail (+ (* nr n) nc))
           (set! tail (+ tail 1))))
       (loop (+ head 1))])))
