#lang racket
;; Source: AIMA 3rd ed., Fig. 9.6 (FOL-BC-ASK).

(require "load.rkt" "unify.rkt")

(provide match-facts match-rules prove-all prove-goal query ask)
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

(define (prove-all goals bindings [visited '()])
  (cond
    [(null? goals) (list bindings)]
    [else
     (let ([result (prove-goal (car goals) bindings visited)])
       (define (explore candidates)
         (cond
           [(null? candidates) '()]
           [else
            (append
             (prove-all (cdr goals) (car candidates) visited)
             (explore (cdr candidates)))]))
       (explore result))]))

(define (normalize-goal goal)
  (define names (make-hash))

  (define (walk x)
    (cond
      [(variable? x)
       (hash-ref! names x
                  (lambda ()
                    (string->symbol
                     (format "?v~a" (hash-count names)))))]
      [(pair? x)
       (cons (walk (car x)) (walk (cdr x)))]
      [else x]))

  (walk goal))

(define (prove-goal goal bindings [visited '()])
  (define current (normalize-goal (substitute goal bindings)))
  (define direct (match-facts goal bindings))

  (define (explore candidates)
    (cond
      [(null? candidates) '()]
      [else
       (let ([ifs (car (car candidates))]
             [b (cadr (car candidates))])
         (append
          (prove-all ifs b (cons current visited))
          (explore (cdr candidates))))]))

  (if (member current visited)
      direct
      (append direct
              (explore (match-rules goal bindings)))))

(define (query goal)
  (define results (prove-goal goal '()))

  (define (convert results)
    (cond
      [(null? results) '()]
      [else
       (cons (substitute goal (car results))
             (convert (cdr results)))]))

  (remove-duplicates (convert results)))

;; Not from an outside source. Written by Claude (AI); the need for it
;; (the closed-world problem) was raised by Jihane.
;; Like query, but says what an empty answer means.
(define (ask goal)
  (define answers (query goal))
  (cond
    [(null? answers)
     (printf "No proof found for ~a. This does not mean it is false, only that the KB cannot prove it.\n" goal)
     '()]
    [else
     (for ([a (in-list answers)]) (printf "~a\n" a))
     answers]))
  

(module+ test
  (require rackunit)

  (check-equal? (query '(has-hair chester))
                '((has-hair chester)))

  (check-equal? (query '(mammal chester))
                '((mammal chester)))

  (check-equal? (query '(cheetah chester))
                '((cheetah chester)))

  (check-equal? (query '(tiger tara))
                '((tiger tara)))

  (check-equal? (query '(cheetah mystery2))
                '())

  (check-equal? (query '(mammal tara))
                '((mammal tara)))

  (check-equal? (query '(cheetah ?x))
                '((cheetah chester))))
