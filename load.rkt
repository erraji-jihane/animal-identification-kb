#lang racket
;; load.rkt -- D1: read the KB file and index it (handout 3.1)
;; Three hash tables so we never scan the whole list:
;;   facts-by-name   : name -> facts starting with it          (for BC)
;;   rules-by-then   : name -> rules that CONCLUDE it           (for BC)
;;   rules-by-if     : name -> rules that NEED it in an "if"    (for FC)
;; Written by Claude (AI); hash tables are standard Racket:
;;   https://docs.racket-lang.org/reference/hashtables.html
(require racket/runtime-path)
(provide (struct-out rule) facts rules facts-for rules-concluding rules-needing)

(define-runtime-path kb-file "animals.kb")
(define data (file->list kb-file))
(define facts (rest (first data)))

(struct rule (name ifs then) #:transparent)
(define (parse-rule r)
  (rule (first r) (rest (second r)) (second (third r))))
(define rules (map parse-rule (rest (second data))))

(define (add! table key val)
  (hash-update! table key (lambda (l) (append l (list val))) '()))
(define facts-by-name (make-hash))
(define rules-by-then (make-hash))
(define rules-by-if (make-hash))
(for ([f facts]) (add! facts-by-name (first f) f))
(for ([r rules])
  (add! rules-by-then (first (rule-then r)) r)
  (for ([c (remove-duplicates (map first (rule-ifs r)))]) (add! rules-by-if c r)))

(define (facts-for name) (hash-ref facts-by-name name '()))
(define (rules-concluding name) (hash-ref rules-by-then name '()))
(define (rules-needing name) (hash-ref rules-by-if name '()))
