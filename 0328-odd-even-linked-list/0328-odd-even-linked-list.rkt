#|
Brute Force

(define/contract (odd-even-list head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (define (collect start)
    (let loop ([curr start] [acc '()])
      (cond
        [(and curr (list-node-next curr))
         (loop (list-node-next (list-node-next curr)) (cons (list-node-val curr) acc))]
        [curr (reverse (cons (list-node-val curr) acc))]
        [else (reverse acc)])))
  (when head
    (let loop ([curr head] [vals (append (collect head) (collect (list-node-next head)))])
      (when curr
        (set-list-node-val! curr (car vals))
        (loop (list-node-next curr) (cdr vals)))))
  head)
|#

#|
Better Approach

(define/contract (odd-even-list head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (define nodes
    (let loop ([curr head] [index 1] [odds '()] [evens '()])
      (cond
        [(not curr) (append (reverse odds) (reverse evens))]
        [(odd? index) (loop (list-node-next curr) (add1 index) (cons curr odds) evens)]
        [else (loop (list-node-next curr) (add1 index) odds (cons curr evens))])))
  (cond
    [(null? nodes) #f]
    [else
     (for ([a nodes] [b (cdr nodes)])
       (set-list-node-next! a b))
     (set-list-node-next! (last nodes) #f)
     (car nodes)]))
|#

(define/contract (odd-even-list head)
  (-> (or/c list-node? #f) (or/c list-node? #f))
  (cond
    [(or (not head) (not (list-node-next head))) head]
    [else
     (define even-head (list-node-next head))
     (let loop ([odd head] [even even-head])
       (cond
         [(and even (list-node-next even))
          (set-list-node-next! odd (list-node-next even))
          (define next-odd (list-node-next odd))
          (set-list-node-next! even (list-node-next next-odd))
          (loop next-odd (list-node-next even))]
         [else (set-list-node-next! odd even-head)]))
     head]))