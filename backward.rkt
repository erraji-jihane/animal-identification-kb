#lang racket

(require "load.rkt" "unify.rkt")

(provide match-facts)

(define (match-facts goal bindings)
  (define (search facts)
    (cond
      [(null? facts) '()]
      [else
       (let ([result (unify goal (car facts) bindings)])
         (if result
             (cons result (search (cdr facts)))
             (search (cdr facts))))]))
  (search (facts-for (car goal))))

(module+ test
  (require rackunit)

  ;; Write your tests here
)