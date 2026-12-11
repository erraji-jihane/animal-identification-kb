#lang racket

(require "load.rkt" "unify.rkt")

(provide match-facts match-rules)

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

(define (match-rules goal bindings)
  (define (search rules)
    (cond
      [(null? rules) '()]
      [else
       (let* ([r (car rules)]
              [renamed (rename-variables
                        (list (rule-ifs r) (rule-then r)))]
              [ifs (car renamed)]
              [then (cadr renamed)]
              [result (unify goal then bindings)])
         (if result
             (cons (list ifs result) (search (cdr rules)))
             (search (cdr rules))))]))
  (search (rules-concluding (car goal))))

(define (prove-all goals bindings)
  (cond
    [(null? goals) (list bindings)]
    [else
     (let ([result (prove-goal (car goals) bindings)])
       (define (explore candidates)
         (cond
           [(null? candidates) '()]
           [else
            (append
             (prove-all (cdr goals) (car candidates))
             (explore (cdr candidates)))]))
       (explore result))]))

(module+ test
  (require rackunit)

  ;; Write your tests here
)