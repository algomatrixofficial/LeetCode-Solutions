#|
Brute Force

(define my-linked-list%
  (class object%
    (super-new)
    (init-field)
    (define arr '())

    (define/public (get index)
      (if (< index (length arr)) (list-ref arr index) -1))

    (define/public (add-at-head val) (add-at-index 0 val))

    (define/public (add-at-tail val) (add-at-index (length arr) val))

    (define/public (add-at-index index val)
      (when (<= index (length arr))
        (set! arr (append (take arr index) (list val) (drop arr index)))))

    (define/public (delete-at-index index)
      (when (< index (length arr))
        (set! arr (append (take arr index) (drop arr (add1 index))))))))
|#

#|
Better Approach

(struct snode (val next) #:mutable)

(define my-linked-list%
  (class object%
    (super-new)
    (init-field)
    (define dummy (snode 0 #f))
    (define size 0)

    (define/private (walk start steps)
      (for/fold ([curr start]) ([_ (in-range steps)]) (snode-next curr)))

    (define/public (get index)
      (if (>= index size) -1 (snode-val (walk (snode-next dummy) index))))

    (define/public (add-at-head val) (add-at-index 0 val))

    (define/public (add-at-tail val) (add-at-index size val))

    (define/public (add-at-index index val)
      (when (<= index size)
        (define prev (walk dummy index))
        (set-snode-next! prev (snode val (snode-next prev)))
        (set! size (add1 size))))

    (define/public (delete-at-index index)
      (when (< index size)
        (define prev (walk dummy index))
        (set-snode-next! prev (snode-next (snode-next prev)))
        (set! size (sub1 size))))))
|#

(struct dnode (val prev next) #:mutable)

(define my-linked-list%
  (class object%
    (super-new)
    (init-field)
    (define head (dnode 0 #f #f))
    (define tail (dnode 0 #f #f))
    (set-dnode-next! head tail)
    (set-dnode-prev! tail head)
    (define size 0)

    (define/private (node-at index)
      (if (< index (- size index))
          (for/fold ([curr (dnode-next head)]) ([_ (in-range index)]) (dnode-next curr))
          (for/fold ([curr (dnode-prev tail)]) ([_ (in-range (- size 1 index))]) (dnode-prev curr))))

    (define/public (get index)
      (if (>= index size) -1 (dnode-val (node-at index))))

    (define/public (add-at-head val) (add-at-index 0 val))

    (define/public (add-at-tail val) (add-at-index size val))

    (define/public (add-at-index index val)
      (when (<= index size)
        (define after (if (= index size) tail (node-at index)))
        (define before (dnode-prev after))
        (define node (dnode val before after))
        (set-dnode-next! before node)
        (set-dnode-prev! after node)
        (set! size (add1 size))))

    (define/public (delete-at-index index)
      (when (< index size)
        (define node (node-at index))
        (set-dnode-next! (dnode-prev node) (dnode-next node))
        (set-dnode-prev! (dnode-next node) (dnode-prev node))
        (set! size (sub1 size))))))