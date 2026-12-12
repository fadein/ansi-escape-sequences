(import scheme)
(load "../ansi-escape-sequences.scm")
(import ansi-escape-sequences)

(cond-expand
 (chicken-4
  (use posix))
 ((or chicken-5 chicken-6)
  (import (chicken port))))

(set-buffering-mode! (current-output-port) #:none)
(display (save-cursor-position))
(for-each (lambda (letter)
            (display letter)
            (cursor-forward 1))
          '("C" "H" "I" "C" "K" "E" "N"))

(display " ")
(for-each (lambda (letter)
            (display (set-text '(bg-black fg-yellow) letter))
            (cursor-forward 1))
          '("r" "o" "c" "k" "s" "!"))

(sleep 1)
(display (restore-cursor-position))
(display (erase-line))

(for-each (lambda (letter)
            (display letter)
            (cursor-forward 1))
          '("C" "H" "I" "C" "K" "E" "N"))

(display " ")
(for-each (lambda (letter)
            (display (set-text '(bg-red fg-white) letter))
            (cursor-forward 1))
          '("r" "u" "l" "e" "s" "!"))

(newline)
