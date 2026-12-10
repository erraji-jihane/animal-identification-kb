#lang racket
;; forward.rkt -- forward chaining
;; Source: loop idea from AIMA 3rd ed., Figure 9.3 (FOL-FC-ASK)
;; Racket code written by Claude (AI) from that idea.
(require "load.rkt" "unify.rkt")
(provide forward-chain show-forward)

(define (forward-chain)
  (define wm (make-hash))      ; holds every known fact
  (define index (make-hash))   ; like facts-by-name - new facts are added to it
  (define (add-index! f)       ; add a fact to the index under its property name
    (hash-update! index (first f) (lambda (l) (cons f l)) '()))
  (for ([f facts]) (hash-set! wm f '(given)) (add-index! f)) ; copy things form kb to the wm and index

  (define (matches conds b)
  (if (null? conds)
      (list (cons b '()))
      (for*/list ([f (hash-ref index (first (first conds)) '())]
                  [b2 (in-value (unify (first conds) f b))]
                  #:when b2
                  [r (matches (rest conds) b2)])
        (cons (car r) (cons f (cdr r))))))  
)
