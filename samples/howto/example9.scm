(use text.ncurses)

(define (main args)
  (initscr)
  (unless (has-colors)
    (endwin)
    (exit 1 "Your terminal does not support color"))
  (start-color)
  (init-pair 1 COLOR_RED COLOR_BLACK)

  (attron (COLOR_PAIR 1))
  (print-in-middle stdscr (quotient LINES 2) 0 0
                   "Voila !!! In color ...")
  (attroff (COLOR_PAIR 1))
  (getch)
  (endwin)
  0)

(define (print-in-middle win starty startx width string)
  (define wi (or win stdscr))
  (define-values [y x] (getyx wi))
  (let* ([y (if (zero? starty) y starty)]
         [width (if (zero? width) 80 width)]
         [len (string-length string)]
         [x (+ startx (round->exact (/ (- width len) 2)))])
    (mvwprintw wi y x "%s" string)
    (refresh)))
