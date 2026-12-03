(use text.ncurses)
(use gauche.native-type)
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

  (set! *startx* (quotient (- 80 WIDTH) 2))
  (set! *starty* (quotient (- 24 HEIGHT) 2))

  (let* ([menu-win (newwin HEIGHT WIDTH *starty* *startx*)]
         [choice 1]
         [event (make-native-handle <MEVENT>)])
    (keypad menu-win #t)
    (mvprintw 23 1 "Click on Exit to quit \
                    (Works best in a virtual console)")
    (refresh)
    (print-menu menu-win choice)
    (mousemask ALL_MOUSE_EVENTS)
    (let/cc break
      (let loop ()
        (let1 c (wgetch menu-win)
          (when (eqv? c KEY_MOUSE)
            (when (eqv? (getmouse (native& event)) OK)
              (when (logand (native. event 'bstate) BUTTON1_PRESSED)
                (set! choice (report-choice (+ (native. event 'x) 1)
                                            (+ (native. event 'y) 1)))
                (cond [(eqv? choice -1) (break)] ;exit loop
                      [(integer? choice)
                       (mvprintw 22 1 "Choice made is : %d \
                                       String Chosen is \"%10s\""
                                 choice (~ *choices* (- choice 1)))
                       (refresh)])))
            (print-menu menu-win choice)))
        (loop)))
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

(define (report-choice mouse-x mouse-y)
  (let ([i (+ *startx* 2)]
        [j (+ *starty* 3)]
        [nchoices (size-of *choices*)])
    (let loop ([choice 0])
      (cond [(= choice nchoices) #f] ; no choice
            [(and (= mouse-y (+ j choice))
                  (<= i mouse-x (+ i (string-length (~ *choices* choice)))))
             (if (= choice (- nchoices 1)) -1 (+ choice 1))]
            [else (loop (+ choice 1))]))))
