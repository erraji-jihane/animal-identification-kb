#lang racket
;; try-load.rkt -- check that load.rkt reads each KB file
;; Run: racket try-load.rkt
(require racket/runtime-path)
(define-runtime-path loader "load.rkt")

;; Load load.rkt in a fresh namespace with KB set to kb (#f = not set),
;; so each KB file is read on its own. Returns the rule and fact counts.
(define (load-kb kb)
  (parameterize ([current-namespace (make-base-namespace)]
                 [current-environment-variables
                  (environment-variables-copy (current-environment-variables))])
    (if kb
        (putenv "KB" kb)
        (environment-variables-set! (current-environment-variables) #"KB" #f))
    (values (length (dynamic-require loader 'rules))
            (length (dynamic-require loader 'facts)))))

(define (check name kb want-rules want-facts)
  (define-values (r f) (load-kb kb))
  (define ok (and (= r want-rules) (= f want-facts)))
  (printf "~a  ~a: ~a rules (want ~a), ~a facts (want ~a)\n"
          (if ok "PASS" "FAIL") name r want-rules f want-facts)
  ok)

(define (check-missing kb)
  (define ok
    (with-handlers ([exn:fail:filesystem? (lambda (e) #t)])
      (load-kb kb)
      #f))
  (printf "~a  ~a: loading a missing file gives an error\n" (if ok "PASS" "FAIL") kb)
  ok)

(define results
  (list (check "animals.kb (KB not set)" #f 15 37)
        (check "cartoons.kb" "cartoons.kb" 22 38)
        (check-missing "nope.kb")))

(unless (andmap values results) (exit 1))
