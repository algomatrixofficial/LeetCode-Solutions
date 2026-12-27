#|
Brute Force

(define/contract (max-level x fastRate slowRate t)
  (-> exact-integer? exact-integer? exact-integer? exact-integer? exact-integer?)
  (let loop ([level x] [time t])
    (define cost (if (< level 70) fastRate slowRate))
    (if (and (< level 100) (>= time cost))
        (loop (+ level 1) (- time cost))
        level)))
|#

(define/contract (max-level x fastRate slowRate t)
  (-> exact-integer? exact-integer? exact-integer? exact-integer? exact-integer?)
  (define k1 (if (< x 70) (min (- 70 x) (quotient t fastRate)) 0))
  (define level (+ x k1))
  (define time (- t (* k1 fastRate)))
  (if (>= level 70)
      (+ level (min (- 100 level) (quotient time slowRate)))
      level))
