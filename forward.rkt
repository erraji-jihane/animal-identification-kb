#lang racket
;; forward.rkt -- forward chaining
;; Source: loop idea from AIMA 3rd ed., Figure 9.3 (FOL-FC-ASK)
;; Racket code written by Claude (AI) from that idea.
(require "load.rkt" "unify.rkt")
(require racket/runtime-path)
(provide forward-chain forward-facts show-forward save-derived)

(define (forward-chain)
  (define wm (make-hash))      ; holds every known fact
  (define index (make-hash))   ; like facts-by-name - new facts are added to it
  (define (add-index! f)       ; add a fact to the index under its property name
    (hash-update! index (first f) (lambda (l) (cons f l)) '()))
  (for ([f facts]) (hash-set! wm f '((given))) (add-index! f)) ; copy things form kb to the wm and index

  (define (matches conds b)
  (if (null? conds)
      (list (cons b '()))
      (for*/list ([f (hash-ref index (first (first conds)) '())]
                  [b2 (in-value (unify (first conds) f b))]
                  #:when b2
                  [r (matches (rest conds) b2)])
        (cons (car r) (cons f (cdr r))))))

  ;; rules to re-check: at first all of them, later only rules that need a new fact
  (define dirty (make-hasheq))
  (for ([r rules]) (hash-set! dirty r #t))

  ;; ADDED: one pass over the rules to re-check; returns #t if a new fact was added
  (define (one-pass)
    (define changed? #f)
    (for ([r rules] #:when (hash-ref dirty r #f))
      (hash-remove! dirty r)
      (for ([m (matches (rule-ifs r) '())])
        (define new-fact (substitute (rule-then r) (car m)))   ; conclusion with bindings
        (define why (list (rule-name r) (cdr m)))              ; rule + facts used
        (cond
          [(hash-has-key? wm new-fact)                         ; already known:
           (unless (member why (hash-ref wm new-fact))         ; keep only a NEW way
             (hash-update! wm new-fact (lambda (l) (append l (list why)))))]
          [else
           (hash-set! wm new-fact (list why))
           (add-index! new-fact)
           (for ([r2 (rules-needing (first new-fact))]) (hash-set! dirty r2 #t)) ; rules-by-if
           (set! changed? #t)])))
    changed?)

  ;; ADDED: repeat until a full pass adds nothing, then return the memory
  (let loop ()
    (when (one-pass) (loop)))
  wm)

;; ADDED: all known facts, sorted
(define (forward-facts)
  (sort (hash-keys (forward-chain))
        string<? #:key (lambda (f) (format "~a" f))))

;; ADDED: print every derived fact with the rule(s) that concluded it
(define (show-forward)
  (define wm (forward-chain))
  (for ([f (forward-facts)])
    (define whys (hash-ref wm f))
    (unless (equal? whys '((given)))
      (printf "~a\n" f)
      (for ([w whys] #:unless (eq? (first w) 'given)) ; a given fact has no rule to print
        (printf "   by ~a from ~a\n" (first w) (second w))))))

;; write the derived facts to derived.kb (next to this file), once, after chaining.
;; Never into the KB file: given facts and conclusions stay apart.
(define-runtime-path derived-file "derived.kb")
(define (save-derived [file derived-file])
  (define wm (forward-chain))
  (define derived                       ; every fact that is not just given
    (for/list ([f (sort (hash-keys wm) string<? #:key (lambda (f) (format "~a" f)))]
               #:unless (equal? (hash-ref wm f) '((given))))
      f))
  (with-output-to-file file #:exists 'replace
    (lambda ()
      (printf ";; derived.kb -- facts derived by forward chaining from ~a\n"
              (or (getenv "KB") "animals.kb"))  ; same default as load.rkt
      (printf ";; written by save-derived in forward.rkt; do not edit by hand\n")
      (for ([f derived]) (writeln f))))
  (printf "wrote ~a derived facts to ~a\n" (length derived) file))
