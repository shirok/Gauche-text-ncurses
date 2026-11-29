(use text.ncurses)
(use srfi.42)

(define *debug* #f)

(define-class <win-border> ()
  ((chtype :init-keyword :chtype)
   (ls     :init-keyword :ls)
   (rs     :init-keyword :rs)
   (ts     :init-keyword :ts)
   (bs     :init-keyword :bs)
   (tl     :init-keyword :tl)
   (tr     :init-keyword :tr)
   (bl     :init-keyword :bl)
   (br     :init-keyword :br)))

(define-class <win> ()
  ((startx :init-keyword :startx)
   (starty :init-keyword :starty)
   (height :init-keyword :height)
   (width  :init-keyword :width)
   (border :init-keyword :border :init-form (make <win-border>))))

(define (main args)
  (define win (make <win>))
  (initscr)
  (start-color)
  (cbreak)
  (keypad stdscr #t)
  (noecho)
  (init-pair 1 COLOR_CYAN COLOR_BLACK)

  (init-win-params win)
  (print-win-params win)

  (attron (COLOR_PAIR 1))
  (printw "Press F1 to exit")
  (refresh)
  (attroff (COLOR_PAIR 1))

  (create-box win #t)
  (let loop ()
    (let1 ch (getch)
      (cond [(eqv? ch (KEY_F 1))]         ;exit loop
            [(eqv? ch KEY_LEFT)
             (create-box win #f)
             (dec! (~ win'startx))
             (create-box win #t)
             (loop)]
            [(eqv? ch KEY_RIGHT)
             (create-box win #f)
             (inc! (~ win'startx))
             (create-box win #t)
             (loop)]
            [(eqv? ch KEY_UP)
             (create-box win #f)
             (dec! (~ win'starty))
             (create-box win #t)
             (loop)]
            [(eqv? ch KEY_DOWN)
             (create-box win #f)
             (inc! (~ win'starty))
             (create-box win #t)
             (loop)]
            [else (loop)])))
  (endwin)
  0)

(define (init-win-params win)
  (set! (~ win'height) 3)
  (set! (~ win'width) 10)
  (set! (~ win'starty) (quotient (- LINES (~ win'height)) 2))
  (set! (~ win'startx) (quotient (- COLS (~ win'width)) 2))

  (set! (~ win'border'ls) #\|)
  (set! (~ win'border'rs) #\|)
  (set! (~ win'border'ts) #\-)
  (set! (~ win'border'bs) #\-)
  (set! (~ win'border'tl) #\+)
  (set! (~ win'border'tr) #\+)
  (set! (~ win'border'bl) #\+)
  (set! (~ win'border'br) #\+))

(define (print-win-params win)
  (when *debug*
    (mvprintw 25 0 "%d %d %d %d"
              (~ win'startx) (~ win'starty) (~ win'width) (~ win'height))))

(define (create-box win flag)
  (let ([x (~ win'startx)]
        [y (~ win'starty)]
        [w (~ win'width)]
        [h (~ win'height)])
    (if flag
      (begin
        (mvaddch y x (~ win'border'tl))
        (mvaddch y (+ x w) (~ win'border'tr))
        (mvaddch (+ y h) x (~ win'border'bl))
        (mvaddch (+ y h) (+ x w) (~ win'border'br))
        (mvhline y (+ x 1) (~ win'border'ts) (- w 1))
        (mvhline (+ y h) (+ x 1) (~ win'border'bs) (- w 1))
        (mvvline (+ y 1) x (~ win'border'ls) (- h 1))
        (mvvline (+ y 1) (+ x w) (~ win'border'rs) (- h 1)))
      (do-ec (: j y (+ y h 1))
             (: i x (+ x w 1))
             (mvaddch j i #\space))))
  (refresh))
