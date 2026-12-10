#lang racket
;; tests.rkt -- run with: raco test tests.rkt
(require rackunit "unify.rkt" "load.rkt")

;; unification
(check-equal? (unify '(has-hair ?x) '(has-hair max)) '((?x max)))
(check-equal? (unify '(has-hair max) '(has-hair max)) '())
(check-false  (unify '(has-hair ?x) '(eats-meat max)))      ; different names
(check-false  (unify '(has-hair leo) '(has-hair max)))      ; different individuals
(check-false  (unify '(p ?x ?x) '(p a b)))                  ; conflicting binding
(check-equal? (unify '(p ?x ?x) '(p a a)) '((?x a)))
(check-false  (unify '?x '(f ?x)))                          ; occurs check
(check-equal? (substitute '(mammal ?x) '((?x max))) '(mammal max))

;; loading and indexes
(check-equal? (length rules) 15)
(check-equal? (length (rules-concluding 'mammal)) 2)        ; R1, R2
(check-equal? (length (rules-concluding 'bird)) 2)          ; R3, R4
(check-equal? (length (rules-needing 'mammal)) 6)           ; R5 to R10
(check-not-false (member '(has-hair chester) (facts-for 'has-hair)))
(check-equal? (facts-for 'no-such-name) '())