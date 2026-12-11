#lang racket
;; tests-cartoons.rkt -- backward chaining on the cartoon KB
;; Run: raco test tests-cartoons.rkt (it sets KB=cartoons.kb itself)
(require racket/runtime-path)
(define-runtime-path backward "backward.rkt")

;; Load backward.rkt (and load.rkt under it) in a fresh namespace with
;; KB=cartoons.kb, so these tests use the cartoon KB whatever KB is set to.
(define query
  (parameterize ([current-namespace (make-base-namespace)]
                 [current-environment-variables
                  (environment-variables-copy (current-environment-variables))])
    (putenv "KB" "cartoons.kb")
    (dynamic-require backward 'query)))

(module+ test
  (require rackunit)
  (check-equal? (length (query '(villain ?who))) 6)
  (check-equal? (length (query '(is-hero ?who))) 7)
  (check-equal? (query '(main-hero ?who)) '((main-hero spider-man)))
  (check-equal? (query '(sidekick ?who)) '((sidekick toothless)))
  (check-equal? (query '(trickster ?who)) '((trickster pink-panther)))
  (check-equal? (query '(main-hero angelo)) '())              ; too few facts
  (check-equal? (query '(is-clever angelo)) '((is-clever angelo))))
