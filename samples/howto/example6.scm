(use text.ncurses)

(define (main args)
  (initscr)
  (start-color)

  (init-pair 1 COLOR_CYAN COLOR_BLACK)
  (printw "A Big string which i didn't care to type fully ")
  (mvchgat 0 0 -1 A_BLINK 1)
  (refresh)
  (getch)
  (endwin)
  0
  )
