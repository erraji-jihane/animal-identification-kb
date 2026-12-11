#lang racket

(require racket/runtime-path)
(provide (struct-out rule) facts rules facts-for rules-concluding rules-needing fact-known?)

(define-runtime-path kb-file (or (getenv "KB") "animals.kb"))
(define data (file->list kb-file))
(define (block label) (rest (assq label data)))  
(define facts (block 'facts))

(struct rule (name ifs then) #:transparent)
(define (parse-rule r)
  (rule (first r) (rest (second r)) (second (third r))))
(define rules (map parse-rule (block 'rules)))

;; lookup tables
(define (add! table key val)         ; cons is O(1); lists come out newest first
  (hash-update! table key (lambda (l) (cons val l)) '()))
(define facts-by-name (make-hash))   ; name -> facts starting with it
(define rules-by-then (make-hash))   ; name -> rules that conclude it
(define rules-by-if (make-hash))     ; name -> rules that need it in an "if"
(for ([f facts]) (add! facts-by-name (first f) f))
(for ([r rules])
  (add! rules-by-then (first (rule-then r)) r)
  (for ([c (remove-duplicates (map first (rule-ifs r)))]) (add! rules-by-if c r)))
;; reverse each list once, so lookups give results in file order
(for* ([table (list facts-by-name rules-by-then rules-by-if)]
       [key (hash-keys table)])
  (hash-update! table key reverse))

(define (facts-for name) (hash-ref facts-by-name name '()))
(define (rules-concluding name) (hash-ref rules-by-then name '()))
(define (rules-needing name) (hash-ref rules-by-if name '()))

;; hash set of whole facts: is this exact fact in the KB file? (given facts only)
(define known-facts (list->set facts))
(define (fact-known? f) (set-member? known-facts f))

;; tests -- run with: raco test load.rkt (KB not set: they expect animals.kb)
(module+ test
  (require rackunit)
  (check-equal? (length rules) 15)
  (check-equal? (length (rules-concluding 'mammal)) 2)        ; R1, R2
  (check-equal? (length (rules-concluding 'bird)) 2)          ; R3, R4
  (check-equal? (length (rules-needing 'mammal)) 6)           ; R5 to R10
  (check-not-false (member '(has-hair chester) (facts-for 'has-hair)))
  (check-equal? (facts-for 'no-such-name) '())
  (check-true  (fact-known? '(has-hair chester)))
  (check-false (fact-known? '(has-hair leo)))
  (check-false (fact-known? '(mammal chester))))             ; derived, not given