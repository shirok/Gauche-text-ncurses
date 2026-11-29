(use text.ncurses)
(use gauche.sequence)

(define-constant WIDTH 30)
(define-constant HEIGHT 10)

(define *startx* 0)
(define *starty* 0)

(define *choices* '#("Choice 1"
                     "Choice 2"
                     "Choice 3"
                     "Choice 4"
                     "Exit"))

(define (main args)
  (define choice 0)

  (initscr)
  (clear)
  (noecho)
  (cbreak)
  (let* ([startx (quotient (- 80 WIDTH) 2)]
         [starty (quotient (- 24 HEIGHT) 2)]
         [menu-win (newwin HEIGHT WIDTH starty startx)]
         [highlight 1])
    (keypad menu-win #t)
    (mvprintw 0 0 "Use arrow keys to go up and down. \
                   Press enter to select a choice")
    (refresh)
    (print-menu menu-win highlight)
    (let loop ()
      (let1 c (wgetch menu-win)
        (cond [(eqv? c KEY_UP)
               (if (= highlight 1)
                 (set! highlight (size-of *choices*))
                 (dec! highlight))]
              [(eqv? c KEY_DOWN)
               (if (= highlight (size-of *choices*))
                 (set! highlight 1)
                 (inc! highlight))]
              [(eqv? c 10)
               (set! choice highlight)]
              [else
               (mvprintw 24 0 "Charcter pressed is = %3d Hopefully it can be printed as '%c'"
                         c c)
               (refresh)])
        (print-menu menu-win highlight)
        (when (zero? choice)
          (loop))))
    (mvprintw 23 0 "You chose choice %d with choice string %s\n"
              choice (~ *choices* (- choice 1)))
    (clrtoeol)
    (refresh)
    (getch)
    (endwin)
    0))

(define (print-menu menu-win highlight)
  (box menu-win 0 0)
  (let ([x 2]
        [y 2])
    (dotimes [i (size-of *choices*)]
      (cond [(eqv? highlight (+ i 1))
             (wattron menu-win A_REVERSE)
             (mvwprintw menu-win y x "%s" (~ *choices* i))
             (wattroff menu-win A_REVERSE)]
            [else
             (mvwprintw menu-win y x "%s" (~ *choices* i))])
      (inc! y))
    (wrefresh menu-win)))
