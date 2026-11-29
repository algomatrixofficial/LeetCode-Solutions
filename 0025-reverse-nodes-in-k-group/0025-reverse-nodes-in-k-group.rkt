#|
Brute Force

(define/contract (reverse-k-group head k)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (define (to-list n) (if n (cons (list-node-val n) (to-list (list-node-next n))) '()))
  (define (chunks l)
    (if (>= (length l) k)
        (append (reverse (take l k)) (chunks (drop l k)))
        l))
  (foldr (lambda (x next) (list-node x next)) #f (chunks (to-list head))))
|#

#|
Better Approach

(define/contract (reverse-k-group head k)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (define enough
    (let loop ([p head] [i 0])
      (cond [(= i k) #t] [(not p) #f] [else (loop (list-node-next p) (+ i 1))])))
  (if (not enough)
      head
      (let loop ([cur head] [prev #f] [i 0])
        (if (= i k)
            (begin (set-list-node-next! head (reverse-k-group cur k)) prev)
            (let ([nxt (list-node-next cur)])
              (set-list-node-next! cur prev)
              (loop nxt cur (+ i 1)))))))
|#

(define/contract (reverse-k-group head k)
  (-> (or/c list-node? #f) exact-integer? (or/c list-node? #f))
  (define dummy (list-node 0 head))
  (let outer ([group-prev dummy])
    (define kth
      (let loop ([p group-prev] [i 0])
        (if (or (not p) (= i k)) p (loop (list-node-next p) (+ i 1)))))
    (when kth
      (define group-next (list-node-next kth))
      (define first (list-node-next group-prev))
      (let loop ([cur first] [prev group-next])
        (unless (eq? cur group-next)
          (define nxt (list-node-next cur))
          (set-list-node-next! cur prev)
          (loop nxt cur)))
      (set-list-node-next! group-prev kth)
      (outer first)))
  (list-node-next dummy))
