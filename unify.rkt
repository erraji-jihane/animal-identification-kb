#lang racket
;; Source: AIMA 3rd ed., Fig. 9.1 (unification). Written by Jihane from the algorithm.
;; A binding is a list like (?x max). unify returns the bindings or #f.

(provide unify variable? substitute has-variable? rename-variables)

(define (variable? x) ;; blank (variable) or not 
  (and (symbol? x)
       (char=? (string-ref (symbol->string x) 0) #\?)))

(define (unify a b [bindings '()])
  (cond [(not bindings) #f]
        [(equal? a b) bindings]
        [(variable? a) (unify-var a b bindings)]
        [(variable? b) (unify-var b a bindings)]
        [(and (pair? a) (pair? b))                  ; stop at the first failure
         (let ([b1 (unify (first a) (first b) bindings)])
           (and b1 (unify (rest a) (rest b) b1)))]
        [else #f]))

(define (unify-var v x bindings)
  (cond [(assq v bindings) => (lambda (p) (unify (second p) x bindings))]
        [(and (variable? x) (assq x bindings))
         => (lambda (p) (unify v (second p) bindings))]
        [(occurs? v x bindings) #f]
        [else (cons (list v x) bindings)]))

(define (occurs? v x bindings)
  (cond [(equal? v x) #t]
        [(and (variable? x) (assq x bindings))
         => (lambda (p) (occurs? v (second p) bindings))]
        [(pair? x) (or (occurs? v (first x) bindings) (occurs? v (rest x) bindings))]
        [else #f]))

;; replace bound variables by their values
(define (substitute x bindings)
  (cond [(variable? x) (let ([p (assq x bindings)])
                         (if p (substitute (second p) bindings) x))]
        [(pair? x) (cons (substitute (first x) bindings) (substitute (rest x) bindings))]
        [else x]))

(define (has-variable? x)
  (cond [(variable? x) #t]
        [(pair? x) (or (has-variable? (first x)) (has-variable? (rest x)))]
        [else #f]))

;; fresh variable names for each use of a rule (used later by backward chaining)
(define (rename-variables x)
  (define new-names (make-hasheq))      ; same variable -> same new name within one call
  (define (walk t)
    (cond [(variable? t) (hash-ref! new-names t (lambda () (gensym t)))]
          [(pair? t) (cons (walk (first t)) (walk (rest t)))]
          [else t]))
  (walk x))

;; tests -- run with: raco test unify.rkt
(module+ test
  (require rackunit)
  (check-equal? (unify '(has-hair ?x) '(has-hair max)) '((?x max)))
  (check-equal? (unify '(has-hair max) '(has-hair max)) '())
  (check-false  (unify '(has-hair ?x) '(eats-meat max)))      ; different names
  (check-false  (unify '(has-hair leo) '(has-hair max)))      ; different individuals
  (check-false  (unify '(p ?x ?x) '(p a b)))                  ; conflicting binding
  (check-equal? (unify '(p ?x ?x) '(p a a)) '((?x a)))
  (check-false  (unify '?x '(f ?x)))                          ; occurs check
  (check-equal? (substitute '(mammal ?x) '((?x max))) '(mammal max)))
