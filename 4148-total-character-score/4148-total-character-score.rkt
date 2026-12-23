#|
Brute Force

(define/contract (calculate-score word chars limits)
  (-> string? string? (listof exact-integer?) exact-integer?)
  (for/sum ([ch (in-string chars)] [lim limits])
    (for/fold ([got 0]) ([c (in-string word)])
      (if (and (char=? c ch) (< got lim)) (+ got 1) got))))
|#

(define/contract (calculate-score word chars limits)
  (-> string? string? (listof exact-integer?) exact-integer?)
  (define cnt (make-hash))
  (for ([c (in-string word)]) (hash-update! cnt c add1 0))
  (for/sum ([ch (in-string chars)] [lim limits])
    (min (hash-ref cnt ch 0) lim)))
