#|
Brute Force

(define/contract (remove-nth-from-end head n)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (define count (let loop ([curr head] [c 0]) (if curr (loop (list-node-next curr) (+ c 1)) c)))
  (if (= count n)
      (list-node-next head)
      (let ([curr (for/fold ([curr head]) ([i (- count n 1)]) (list-node-next curr))])
        (set-list-node-next! curr (list-node-next (list-node-next curr)))
        head)))
|#

#|
Better Approach

(define/contract (remove-nth-from-end head n)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (define nodes (list->vector (let loop ([curr head]) (if curr (cons curr (loop (list-node-next curr))) '()))))
  (define index (- (vector-length nodes) n))
  (if (= index 0)
      (list-node-next head)
      (begin
        (set-list-node-next! (vector-ref nodes (- index 1)) (list-node-next (vector-ref nodes index)))
        head)))
|#

(define/contract (remove-nth-from-end head n)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (define dummy (list-node 0 head))
  (define fast (for/fold ([fast dummy]) ([i n]) (list-node-next fast)))
  (define slow
    (let loop ([slow dummy] [fast fast])
      (if (list-node-next fast)
          (loop (list-node-next slow) (list-node-next fast))
          slow)))
  (set-list-node-next! slow (list-node-next (list-node-next slow)))
  (list-node-next dummy))
