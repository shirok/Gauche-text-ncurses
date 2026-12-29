;;;
;;; ncurses binding
;;;

(define-module text.ncurses
  (use gauche.native-type)
  (use gauche.ffi)
  (export
   ;; types
   <WINDOW*> <SCREEN*> attr_t chtype mmask_t <MEVENT> <MEVENT*>

   ;; constants
   NCURSES_VERSION NCURSES_MOUSE_VERSION ERR OK

   ;; curs_attr(3x) - video attributes
   A_NORMAL A_ATTRIBUTES A_CHARTEXT A_COLOR A_STANDOUT A_UNDERLINE A_REVERSE
   A_BLINK A_DIM A_BOLD A_ALTCHARSET A_INVIS A_PROTECT A_HORIZONTAL A_LEFT
   A_LOW A_RIGHT A_TOP A_VERTICAL A_ITALIC WA_ATTRIBUTES WA_NORMAL
   WA_STANDOUT WA_UNDERLINE WA_REVERSE WA_BLINK WA_DIM WA_BOLD WA_ALTCHARSET
   WA_INVIS WA_PROTECT WA_HORIZONTAL WA_LEFT WA_LOW WA_RIGHT WA_TOP
   WA_VERTICAL WA_ITALIC COLOR_PAIR

   ;; curs_color(3x) - colors
   COLOR_BLACK COLOR_RED COLOR_GREEN COLOR_YELLOW COLOR_BLUE COLOR_MAGENTA
   COLOR_CYAN COLOR_WHITE

   ;; curs_getch(3x) - key codes
   KEY_CODE_YES KEY_MIN KEY_BREAK KEY_SRESET KEY_RESET KEY_DOWN KEY_UP
   KEY_LEFT KEY_RIGHT KEY_HOME KEY_BACKSPACE KEY_F0 KEY_DL KEY_IL KEY_DC
   KEY_IC KEY_EIC KEY_CLEAR KEY_EOS KEY_EOL KEY_SF KEY_SR KEY_NPAGE
   KEY_PPAGE KEY_STAB KEY_CTAB KEY_CATAB KEY_ENTER KEY_PRINT KEY_LL KEY_A1
   KEY_A3 KEY_B2 KEY_C1 KEY_C3 KEY_BTAB KEY_BEG KEY_CANCEL KEY_CLOSE
   KEY_COMMAND KEY_COPY KEY_CREATE KEY_END KEY_EXIT KEY_FIND KEY_HELP
   KEY_MARK KEY_MESSAGE KEY_MOVE KEY_NEXT KEY_OPEN KEY_OPTIONS KEY_PREVIOUS
   KEY_REDO KEY_REFERENCE KEY_REFRESH KEY_REPLACE KEY_RESTART KEY_RESUME
   KEY_SAVE KEY_SBEG KEY_SCANCEL KEY_SCOMMAND KEY_SCOPY KEY_SCREATE KEY_SDC
   KEY_SDL KEY_SELECT KEY_SEND KEY_SEOL KEY_SEXIT KEY_SFIND KEY_SHELP
   KEY_SHOME KEY_SIC KEY_SLEFT KEY_SMESSAGE KEY_SMOVE KEY_SNEXT KEY_SOPTIONS
   KEY_SPREVIOUS KEY_SPRINT KEY_SREDO KEY_SREPLACE KEY_SRIGHT KEY_SRSUME
   KEY_SSAVE KEY_SSUSPEND KEY_SUNDO KEY_SUSPEND KEY_UNDO KEY_MOUSE
   KEY_RESIZE KEY_MAX KEY_F

   ;; curs_mouse(3x) - mouse event masks
   BUTTON1_RELEASED BUTTON1_PRESSED BUTTON1_CLICKED BUTTON1_DOUBLE_CLICKED
   BUTTON1_TRIPLE_CLICKED BUTTON2_RELEASED BUTTON2_PRESSED BUTTON2_CLICKED
   BUTTON2_DOUBLE_CLICKED BUTTON2_TRIPLE_CLICKED BUTTON3_RELEASED
   BUTTON3_PRESSED BUTTON3_CLICKED BUTTON3_DOUBLE_CLICKED
   BUTTON3_TRIPLE_CLICKED BUTTON4_RELEASED BUTTON4_PRESSED BUTTON4_CLICKED
   BUTTON4_DOUBLE_CLICKED BUTTON4_TRIPLE_CLICKED BUTTON5_RELEASED
   BUTTON5_PRESSED BUTTON5_CLICKED BUTTON5_DOUBLE_CLICKED
   BUTTON5_TRIPLE_CLICKED BUTTON_CTRL BUTTON_SHIFT BUTTON_ALT
   REPORT_MOUSE_POSITION ALL_MOUSE_EVENTS

   ;; variables
   curscr newscr stdscr ttytype COLORS COLOR_PAIRS COLS LINES ESCDELAY
   TABSIZE

   ;; ACS characters (valid only after initscr)
   ACS_ULCORNER ACS_LLCORNER ACS_URCORNER ACS_LRCORNER ACS_LTEE ACS_RTEE
   ACS_BTEE ACS_TTEE ACS_HLINE ACS_VLINE ACS_PLUS ACS_S1 ACS_S9 ACS_DIAMOND
   ACS_CKBOARD ACS_DEGREE ACS_PLMINUS ACS_BULLET ACS_LARROW ACS_RARROW
   ACS_DARROW ACS_UARROW ACS_BOARD ACS_LANTERN ACS_BLOCK ACS_S3 ACS_S7
   ACS_LEQUAL ACS_GEQUAL ACS_PI ACS_NEQUAL ACS_STERLING

   ;; addch(3x)
   addch waddch mvaddch mvwaddch echochar wechochar

   ;; attroff(3x)
   attroff wattroff attron wattron attrset wattrset color-set wcolor-set
   standend wstandend standout wstandout attr-get wattr-get attr-on wattr-on
   attr-off wattr-off attr-set wattr-set chgat wchgat mvchgat mvwchgat

   ;; border(3x)
   border wborder box hline whline vline wvline mvhline mvwhline mvvline
   mvwvline

   ;; cbreak(3x)
   cbreak nocbreak echo noecho halfdelay intrflush keypad meta nodelay raw
   noraw qiflush noqiflush timeout wtimeout notimeout typeahead

   ;; clear(3x)
   erase werase clear wclear clrtobot wclrtobot clrtoeol wclrtoeol

   ;; copywin(3x)
   overlay overwrite copywin

   ;; curs_initscr(3x) - initialization & teardown
   initscr endwin isendwin newterm set-term delscreen

   ;; curs_kernel(3x) - Low-level curses routines
   def-prog-mode def-shell-mode reset-prog-mode reset-shell-mode resetty
   savetty curs-set mvcur napms

   ;; curs_window(3x) - Window manipulation
   newwin delwin mvwin subwin derwin mvderwin dupwin wsyncup syncok
   wcursyncup wsyncdown

   ;; curs_refresh(3x) - Refresh windows or lines
   refresh wrefresh wnoutrefresh doupdate redrawwin wredrawln

   ;; getch(3x)
   getch wgetch mvgetch mvwgetch ungetch has-key

   ;; getbegx(3x)
   getbegx getbegy getcurx getcury getmaxx getmaxy getparx getpary

   ;; getmouse(3x)
   has-mouse getmouse ungetmouse mousemask wenclose mouse-trafo wmouse-trafo
   mouseinterval

   ;; getstr(3x)
   getstr getnstr mvgetstr mvgetnstr wgetstr wgetnstr mvwgetstr mvwgetnstr

   ;; getyx(3x)
   getyx getbegyx getmaxyx getparyx

   ;; getwin(3x)
   unctrl keyname filter nofilter use-env putwin getwin delay-output
   flushinp

   ;; is_cleared(3x)
   is-cleared is-idcok is-idlok is-immedok is-keypad is-leaveok is-nodelay
   is-notimeout is-scrollok is-syncok wgetparent wgetscrreg

   ;; move(3x)
   move wmove

   ;; printw(3x)
   printw wprintw mvprintw mvwprintw

   ;; scr_dump(3x)
   scr-dump scr-restore scr-init scr-set

   ;; start_color(3x)
   start-color init-pair init-color has-colors can-change-color
   color-content pair-content)
  )
(select-module text.ncurses)

;; We treat these as pointer to an opaque object
(define-type <WINDOW*> (make-c-opaque-pointer-type 'WINDOW))
(define-type <SCREEN*> (make-c-opaque-pointer-type 'SCREEN))

(define-type attr_t <uint>)

;; ncurses passes character as chtype to cover wide characters as well.
;; We allow both Scheme character and integer, and returns Scheme character.
(define-type chtype <uint32>)
(define (->chtype obj)
  (cond [(char? obj) (char->integer obj)]
        [(exact-integer? obj)
         (assume-type obj chtype "Integer out of range for chtype:" obj)
         obj]
        [else (error "character or exact integer required, but got:" obj)]))
(define (chtype-> ch) (integer->char ch))

(define-type mmask_t <uint32>)

(define-type <MEVENT>
  (native-type `(.struct MEVENT
                         (id::short
                          x::int
                          y::int
                          z::int
                          bstate::,mmask_t))))
(define-type <MEVENT*> (make-c-pointer-type <MEVENT>))

(with-ffi (dlopen "libncurses") (:c-headers ("ncurses.h"))
  ;; Constants
  ;; NB: TRUE and FALSE are omitted; use #t and #f.
  (define-c-constant NCURSES_VERSION <c-string>)
  (define-c-constant NCURSES_MOUSE_VERSION)
  (define-c-constant ERR)
  (define-c-constant OK)

  ;; curs_attr(3x) - video attributes
  ;; NB: *_ATTRIBUTES is ~0 cast to chtype (32bit)
  (define-c-constant A_NORMAL)
  (define-c-constant A_ATTRIBUTES <uint32>)
  (define-c-constant A_CHARTEXT)
  (define-c-constant A_COLOR)
  (define-c-constant A_STANDOUT)
  (define-c-constant A_UNDERLINE)
  (define-c-constant A_REVERSE)
  (define-c-constant A_BLINK)
  (define-c-constant A_DIM)
  (define-c-constant A_BOLD)
  (define-c-constant A_ALTCHARSET)
  (define-c-constant A_INVIS)
  (define-c-constant A_PROTECT)
  (define-c-constant A_HORIZONTAL)
  (define-c-constant A_LEFT)
  (define-c-constant A_LOW)
  (define-c-constant A_RIGHT)
  (define-c-constant A_TOP)
  (define-c-constant A_VERTICAL)
  (define-c-constant A_ITALIC)
  (define-c-constant WA_ATTRIBUTES <uint32>)
  (define-c-constant WA_NORMAL)
  (define-c-constant WA_STANDOUT)
  (define-c-constant WA_UNDERLINE)
  (define-c-constant WA_REVERSE)
  (define-c-constant WA_BLINK)
  (define-c-constant WA_DIM)
  (define-c-constant WA_BOLD)
  (define-c-constant WA_ALTCHARSET)
  (define-c-constant WA_INVIS)
  (define-c-constant WA_PROTECT)
  (define-c-constant WA_HORIZONTAL)
  (define-c-constant WA_LEFT)
  (define-c-constant WA_LOW)
  (define-c-constant WA_RIGHT)
  (define-c-constant WA_TOP)
  (define-c-constant WA_VERTICAL)
  (define-c-constant WA_ITALIC)

  ;; This is internal macros to define A_* constants.  We need them
  ;; to define COLOR_PAIR
  (define-c-constant NCURSES_ATTR_SHIFT)
  (define (NCURSES_BITS mask shift)     ;this is macro in ncurses.h
    (ash mask (+ shift NCURSES_ATTR_SHIFT)))

  (define (COLOR_PAIR n)
    (logand (NCURSES_BITS n 0) A_COLOR))

  ;; curs_color(3x) - colors
  (define-c-constant COLOR_BLACK)
  (define-c-constant COLOR_RED)
  (define-c-constant COLOR_GREEN)
  (define-c-constant COLOR_YELLOW)
  (define-c-constant COLOR_BLUE)
  (define-c-constant COLOR_MAGENTA)
  (define-c-constant COLOR_CYAN)
  (define-c-constant COLOR_WHITE)

  ;; curs_getch(3x) - key codes
  (define-c-constant KEY_CODE_YES)
  (define-c-constant KEY_MIN)
  (define-c-constant KEY_BREAK)
  (define-c-constant KEY_SRESET)
  (define-c-constant KEY_RESET)
  (define-c-constant KEY_DOWN)
  (define-c-constant KEY_UP)
  (define-c-constant KEY_LEFT)
  (define-c-constant KEY_RIGHT)
  (define-c-constant KEY_HOME)
  (define-c-constant KEY_BACKSPACE)
  (define-c-constant KEY_F0)
  (define-c-constant KEY_DL)
  (define-c-constant KEY_IL)
  (define-c-constant KEY_DC)
  (define-c-constant KEY_IC)
  (define-c-constant KEY_EIC)
  (define-c-constant KEY_CLEAR)
  (define-c-constant KEY_EOS)
  (define-c-constant KEY_EOL)
  (define-c-constant KEY_SF)
  (define-c-constant KEY_SR)
  (define-c-constant KEY_NPAGE)
  (define-c-constant KEY_PPAGE)
  (define-c-constant KEY_STAB)
  (define-c-constant KEY_CTAB)
  (define-c-constant KEY_CATAB)
  (define-c-constant KEY_ENTER)
  (define-c-constant KEY_PRINT)
  (define-c-constant KEY_LL)
  (define-c-constant KEY_A1)
  (define-c-constant KEY_A3)
  (define-c-constant KEY_B2)
  (define-c-constant KEY_C1)
  (define-c-constant KEY_C3)
  (define-c-constant KEY_BTAB)
  (define-c-constant KEY_BEG)
  (define-c-constant KEY_CANCEL)
  (define-c-constant KEY_CLOSE)
  (define-c-constant KEY_COMMAND)
  (define-c-constant KEY_COPY)
  (define-c-constant KEY_CREATE)
  (define-c-constant KEY_END)
  (define-c-constant KEY_EXIT)
  (define-c-constant KEY_FIND)
  (define-c-constant KEY_HELP)
  (define-c-constant KEY_MARK)
  (define-c-constant KEY_MESSAGE)
  (define-c-constant KEY_MOVE)
  (define-c-constant KEY_NEXT)
  (define-c-constant KEY_OPEN)
  (define-c-constant KEY_OPTIONS)
  (define-c-constant KEY_PREVIOUS)
  (define-c-constant KEY_REDO)
  (define-c-constant KEY_REFERENCE)
  (define-c-constant KEY_REFRESH)
  (define-c-constant KEY_REPLACE)
  (define-c-constant KEY_RESTART)
  (define-c-constant KEY_RESUME)
  (define-c-constant KEY_SAVE)
  (define-c-constant KEY_SBEG)
  (define-c-constant KEY_SCANCEL)
  (define-c-constant KEY_SCOMMAND)
  (define-c-constant KEY_SCOPY)
  (define-c-constant KEY_SCREATE)
  (define-c-constant KEY_SDC)
  (define-c-constant KEY_SDL)
  (define-c-constant KEY_SELECT)
  (define-c-constant KEY_SEND)
  (define-c-constant KEY_SEOL)
  (define-c-constant KEY_SEXIT)
  (define-c-constant KEY_SFIND)
  (define-c-constant KEY_SHELP)
  (define-c-constant KEY_SHOME)
  (define-c-constant KEY_SIC)
  (define-c-constant KEY_SLEFT)
  (define-c-constant KEY_SMESSAGE)
  (define-c-constant KEY_SMOVE)
  (define-c-constant KEY_SNEXT)
  (define-c-constant KEY_SOPTIONS)
  (define-c-constant KEY_SPREVIOUS)
  (define-c-constant KEY_SPRINT)
  (define-c-constant KEY_SREDO)
  (define-c-constant KEY_SREPLACE)
  (define-c-constant KEY_SRIGHT)
  (define-c-constant KEY_SRSUME)
  (define-c-constant KEY_SSAVE)
  (define-c-constant KEY_SSUSPEND)
  (define-c-constant KEY_SUNDO)
  (define-c-constant KEY_SUSPEND)
  (define-c-constant KEY_UNDO)
  (define-c-constant KEY_MOUSE)
  (define-c-constant KEY_RESIZE)
  (define-c-constant KEY_MAX)
  (define (KEY_F n) (+ KEY_F0 n))

  ;; curs_mouse(3x) - mouse event masks
  (define-c-constant BUTTON1_RELEASED)
  (define-c-constant BUTTON1_PRESSED)
  (define-c-constant BUTTON1_CLICKED)
  (define-c-constant BUTTON1_DOUBLE_CLICKED)
  (define-c-constant BUTTON1_TRIPLE_CLICKED)
  (define-c-constant BUTTON2_RELEASED)
  (define-c-constant BUTTON2_PRESSED)
  (define-c-constant BUTTON2_CLICKED)
  (define-c-constant BUTTON2_DOUBLE_CLICKED)
  (define-c-constant BUTTON2_TRIPLE_CLICKED)
  (define-c-constant BUTTON3_RELEASED)
  (define-c-constant BUTTON3_PRESSED)
  (define-c-constant BUTTON3_CLICKED)
  (define-c-constant BUTTON3_DOUBLE_CLICKED)
  (define-c-constant BUTTON3_TRIPLE_CLICKED)
  (define-c-constant BUTTON4_RELEASED)
  (define-c-constant BUTTON4_PRESSED)
  (define-c-constant BUTTON4_CLICKED)
  (define-c-constant BUTTON4_DOUBLE_CLICKED)
  (define-c-constant BUTTON4_TRIPLE_CLICKED)
  (define-c-constant BUTTON5_RELEASED)
  (define-c-constant BUTTON5_PRESSED)
  (define-c-constant BUTTON5_CLICKED)
  (define-c-constant BUTTON5_DOUBLE_CLICKED)
  (define-c-constant BUTTON5_TRIPLE_CLICKED)
  (define-c-constant BUTTON_CTRL)
  (define-c-constant BUTTON_SHIFT)
  (define-c-constant BUTTON_ALT)
  (define-c-constant REPORT_MOUSE_POSITION)
  (define-c-constant ALL_MOUSE_EVENTS)

  ;; public variables
  (define-c-variable curscr <WINDOW*>)
  (define-c-variable newscr <WINDOW*>)
  (define-c-variable stdscr <WINDOW*>)
  (define-c-variable ttytype <c-string>)
  (define-c-variable COLORS <int>)
  (define-c-variable COLOR_PAIRS <int>)
  (define-c-variable COLS <int>)
  (define-c-variable LINES <int>)
  (define-c-variable ESCDELAY <int>)
  (define-c-variable TABSIZE <int>)

  (define-c-variable acs-map (native-type `(.array ,chtype (*))))
  (define (%ncurses-acs ch)
    (let1 idx (->chtype ch)
      (assume (<= 0 idx 255) "ACS array index out of range: ~s" idx)
      (native-aref acs-map idx)))
  ;; The ACS_* values can only be referenced after initscr()
  ;; so we use id macro
  (define-syntax define-acs
    (syntax-rules ()
      [(_ name ch)
       (define-syntax name
         (make-id-transformer
          (syntax-rules+ ()
            [_ (%ncurses-acs ch)])))]))
  (define-acs ACS_ULCORNER #\l) ; upper left corner
  (define-acs ACS_LLCORNER #\m) ; lower left corner
  (define-acs ACS_URCORNER #\k) ; upper right corner
  (define-acs ACS_LRCORNER #\j) ; lower right corner
  (define-acs ACS_LTEE     #\t) ; tee pointing right
  (define-acs ACS_RTEE     #\u) ; tee pointing left
  (define-acs ACS_BTEE     #\v) ; tee pointing up
  (define-acs ACS_TTEE     #\w) ; tee pointing down
  (define-acs ACS_HLINE    #\q) ; horizontal line
  (define-acs ACS_VLINE    #\x) ; vertical line
  (define-acs ACS_PLUS     #\n) ; large plus or crossover
  (define-acs ACS_S1       #\o) ; scan line 1
  (define-acs ACS_S9       #\s) ; scan line 9
  (define-acs ACS_DIAMOND  #\`) ; diamond
  (define-acs ACS_CKBOARD  #\a) ; checker board (stipple)
  (define-acs ACS_DEGREE   #\f) ; degree symbol
  (define-acs ACS_PLMINUS  #\g) ; plus/minus
  (define-acs ACS_BULLET   #\~) ; bullet
  (define-acs ACS_LARROW   #\,) ; arrow pointing left
  (define-acs ACS_RARROW   #\+) ; arrow pointing right
  (define-acs ACS_DARROW   #\.) ; arrow pointing down
  (define-acs ACS_UARROW   #\-) ; arrow pointing up
  (define-acs ACS_BOARD    #\h) ; board of squares
  (define-acs ACS_LANTERN  #\i) ; lantern symbol
  (define-acs ACS_BLOCK    #\0) ; solid square blocky
  (define-acs ACS_S3       #\p) ; scan line 3
  (define-acs ACS_S7       #\r) ; scan line 7
  (define-acs ACS_LEQUAL   #\y) ; less/equal
  (define-acs ACS_GEQUAL   #\z) ; greater/equal
  (define-acs ACS_PI       #\{) ; Pi
  (define-acs ACS_NEQUAL   #\|) ; not equal
  (define-acs ACS_STERLING #\}) ; UK pound sign

  ;; addch(3)
  (define (addch ch) (waddch stdscr ch))
  (define (waddch win ch) (%waddch win (->chtype ch)))
  (define-c-function %waddch `(,<WINDOW*> ,chtype) 'int)
  (define (mvaddch y x ch) (mvwaddch stdscr y x ch))
  (define (mvwaddch win y x ch) (%mvwaddch win y x (->chtype ch)))
  (define-c-function %mvwaddch `(,<WINDOW*> int int ,chtype) 'int)
  (define (echochar ch) (wechochar stdscr ch))
  (define (wechochar win ch) (%wechochar win (->chtype ch)))
  (define-c-function %wechochar `(,<WINDOW*> ,chtype) 'int)

  ;; attroff(3)
  ;; NB: Functons operates on stdscr are macros, so we can't use
  ;; define-c-function.
  ;; NB: The 'opts' arg is unused, so
  (define (attroff attrs) (wattroff stdscr attrs))
  (define-c-function wattroff `(,<WINDOW*> int) 'int)
  (define (attron attrs) (wattron stdscr attrs))
  (define-c-function wattron `(,<WINDOW*> int) 'int)
  (define (attrset attrs) (wattrset stdscr attrs))
  (define-c-function wattrset `(,<WINDOW*> int) 'int)
  (define (color-set color-pair :optional (opts (null-pointer-handle)))
    (%wcolor-set stdscr color-pair opts))
  (define (wcolor-set win color-pair :optional (opts (null-pointer-handle)))
    (%wcolor-set win color-pair opts))
  (define-c-function %wcolor-set `(,<WINDOW*> short void*) 'int)
  (define (standend) (wstandend stdscr))
  (define-c-function wstandend `(,<WINDOW*>) 'int)
  (define (standout) (wstandout stdscr))
  (define-c-function wstandout `(,<WINDOW*>) 'int)
  (define (attr-get :optional (opts (null-pointer-handle)))
    (wattr-get stdscr opts))
  (define (wattr-get win :optional (opts (null-pointer-handle)))
    (let* ([pa (make-native-handle (make-c-pointer-type attr_t))]
           [pp (make-native-handle (make-c-pointer-type <short>))]
           [r (%wattr-get win pa pp opts)])
      (when (eqv? r ERR)
        (error "wattr_get failed"))
      (values (native* pa) (native* pp))))
  (define-c-function %wattr-get `(,<WINDOW*> (,attr_t *) short* void*) 'int)
  (define (attr-on attrs :optional (opts (null-pointer-handle)))
    (%wattr-on stdscr attrs opts))
  (define (wattr-on win attrs :optional (opts (null-pointer-handle)))
    (%wattr-on win attrs opts))
  (define-c-function %wattr-on `(,<WINDOW*> ,attr_t void*) 'int)
  (define (attr-off attrs :optional (opts (null-pointer-handle)))
    (%wattr-off stdscr attrs opts))
  (define (wattr-off win attrs :optional (opts (null-pointer-handle)))
    (%wattr-off win attrs opts))
  (define-c-function %wattr-off `(,<WINDOW*> ,attr_t void*) 'int)
  (define (attr-set attrs cpair :optional (opts (null-pointer-handle)))
    (%wattr-set stdscr attrs cpair opts))
  (define (wattr-set win attrs cpair :optional (opts (null-pointer-handle)))
    (%wattr-set win attrs cpair opts))
  (define-c-function %wattr-set `(,<WINDOW*> ,attr_t short void*) 'int)
  (define (chgat n attr color :optional (opts (null-pointer-handle)))
    (%wchgat stdscr n attr color opts))
  (define (wchgat win n attr color :optional (opts (null-pointer-handle)))
    (%wchgat win n attr color opts))
  (define-c-function %wchgat `(,<WINDOW*> int ,attr_t short void*) 'int)
  (define (mvchgat y x n attr color :optional (opts (null-pointer-handle)))
    (%mvwchgat stdscr y x n attr color opts))
  (define (mvwchgat win y x n attr color :optional (opts (null-pointer-handle)))
    (%mvwchgat win y x n attr color opts))
  (define-c-function %mvwchgat `(,<WINDOW*> int int int ,attr_t short void*) 'int)

  ;; border(3)
  (define (border ls rs ts bs tl tr bl br)
    (wborder stdscr ls rs ts bs tl tr bl br))
  (define (wborder win ls rs ts bs tl tr bl br)
    (%wborder win (->chtype ls) (->chtype rs) (->chtype ts) (->chtype bs)
              (->chtype tl) (->chtype tr) (->chtype bl) (->chtype br)))
  (define-c-function %wborder `(,<WINDOW*>
                                ,chtype ,chtype ,chtype ,chtype
                                ,chtype ,chtype ,chtype ,chtype) 'int)
  (define (box win verch horch) (%box win (->chtype verch) (->chtype horch)))
  (define-c-function %box `(,<WINDOW*> ,chtype ,chtype) 'int)
  (define (hline ch n) (whline stdscr ch n))
  (define (whline win ch n) (%whline win (->chtype ch) n))
  (define-c-function %whline `(,<WINDOW*> ,chtype int) 'int)
  (define (vline ch n) (wvline stdscr ch n))
  (define (wvline win ch n) (%wvline win (->chtype ch) n))
  (define-c-function %wvline `(,<WINDOW*> ,chtype int) 'int)
  (define (mvhline y x ch n) (mvwhline stdscr y x ch n))
  (define (mvwhline win y x ch n) (%mvwhline win y x (->chtype ch) n))
  (define-c-function %mvwhline `(,<WINDOW*> int int ,chtype int) 'int)
  (define (mvvline y x ch n) (mvwvline stdscr y x ch n))
  (define (mvwvline win y x ch n) (%mvwvline win y x (->chtype ch) n))
  (define-c-function %mvwvline `(,<WINDOW*> int int ,chtype int) 'int)

  ;; cbreak(3)
  (define-c-function cbreak '() 'int)
  (define-c-function nocbreak '() 'int)
  (define-c-function echo '() 'int)
  (define-c-function noecho '() 'int)
  (define-c-function halfdelay '(int) 'int)
  (define-c-function intrflush `(,<WINDOW*> bool) 'int)
  (define-c-function keypad `(,<WINDOW*> bool) 'int)
  (define-c-function meta `(,<WINDOW*> bool) 'int)
  (define-c-function nodelay `(,<WINDOW*> bool) 'int)
  (define-c-function raw '() 'int)
  (define-c-function noraw '() 'int)
  (define-c-function qiflush '() 'void)
  (define-c-function noqiflush '() 'void)
  (define-c-function timeout '(int) 'void)
  (define-c-function wtimeout `(,<WINDOW*> int) 'void)
  (define-c-function notimeout `(,<WINDOW*> bool) 'int)
  (define-c-function typeahead '(int) 'int)

  ;; clear(3)
  (define (erase) (werase stdscr))
  (define-c-function werase `(,<WINDOW*>) 'int)
  (define (clear) (wclear stdscr))
  (define-c-function wclear `(,<WINDOW*>) 'int)
  (define (clrtobot) (wclrtobot stdscr))
  (define-c-function wclrtobot `(,<WINDOW*>) 'int)
  (define (clrtoeol) (wclrtoeol stdscr))
  (define-c-function wclrtoeol `(,<WINDOW*>) 'int)

  ;; copywin(3)
  (define-c-function overlay `(,<WINDOW*> ,<WINDOW*>) 'int) ; src, dst
  (define-c-function overwrite `(,<WINDOW*> ,<WINDOW*>) 'int) ; src, dst
  (define-c-function copywin `(,<WINDOW*> ,<WINDOW*>
                               int int int int int int int) 'int)

  ;; curs_initscr (3x) - initialization & teardown
  (define-c-function initscr () <WINDOW*>)
  (define-c-function endwin () 'int)
  (define-c-function isendwin () 'bool)
  (define-c-function newterm `((const char*) ,<FILE*> ,<FILE*>) <SCREEN*>)
  (define-c-function set-term `(,<SCREEN*>) <SCREEN*>)
  (define-c-function delscreen `(,<SCREEN*>) 'void)

  ;; curs_kernel(3x) - Low-level curses routines
  (define-c-function def-prog-mode '() 'int)
  (define-c-function def-shell-mode '() 'int)
  (define-c-function reset-prog-mode '() 'int)
  (define-c-function reset-shell-mode '() 'int)
  (define-c-function resetty '() 'int)
  (define-c-function savetty '() 'int)
  ;; getsxy, setsxy - unsupported, as these are macros
  (define-c-function curs-set '(int) 'int)
  (define-c-function mvcur '(int int int int) 'int)
  (define-c-function napms '(int) 'int)
  ;; ripoffline - need callback

  ;; curs_window(3x) - Window manipulation
  (define-c-function newwin `(int int int int) <WINDOW*>)
  (define-c-function delwin `(,<WINDOW*>) 'int)
  (define-c-function mvwin `(,<WINDOW*> int int) 'int)
  (define-c-function subwin `(,<WINDOW*> int int int int) <WINDOW*>)
  (define-c-function derwin `(,<WINDOW*> int int int int) <WINDOW*>)
  (define-c-function mvderwin `(,<WINDOW*> int int) 'int)
  (define-c-function dupwin `(,<WINDOW*>) <WINDOW*>)
  (define-c-function wsyncup `(,<WINDOW*>) 'void)
  (define-c-function syncok `(,<WINDOW*> bool) 'int)
  (define-c-function wcursyncup `(,<WINDOW*>) 'void)
  (define-c-function wsyncdown `(,<WINDOW*>) 'void)

  ;; curs_refresh(3x) - Refresh windows or lines
  (define-c-function refresh '() 'int)
  (define-c-function wrefresh `(,<WINDOW*>) 'int)
  (define-c-function wnoutrefresh `(,<WINDOW*>) 'int)
  (define-c-function doupdate '() 'int)
  (define-c-function redrawwin `(,<WINDOW*>) 'int)
  (define-c-function wredrawln `(,<WINDOW*> int int) 'int)

  ;; def_prog_mode(3)
  (define-c-function def-prog-mode '() 'int)
  (define-c-function def-shell-mode '() 'int)
  (define-c-function reset-prog-mode '() 'int)
  (define-c-function reset-shell-mode '() 'int)
  (define-c-function resetty '() 'int)
  (define-c-function savetty '() 'int)


  ;; getch(3)
  (define-c-function getch '() 'int)
  (define-c-function wgetch `(,<WINDOW*>) 'int)
  (define-c-function mvgetch '(int int) 'int)
  (define-c-function mvwgetch `(,<WINDOW*> int int) 'int)
  (define-c-function ungetch '(int) 'int)
  (define-c-function has-key '(int) <c-bool>)

  ;; getbegx(3)
  (define-c-function getbegx `(,<WINDOW*>) 'int)
  (define-c-function getbegy `(,<WINDOW*>) 'int)
  (define-c-function getcurx `(,<WINDOW*>) 'int)
  (define-c-function getcury `(,<WINDOW*>) 'int)
  (define-c-function getmaxx `(,<WINDOW*>) 'int)
  (define-c-function getmaxy `(,<WINDOW*>) 'int)
  (define-c-function getparx `(,<WINDOW*>) 'int)
  (define-c-function getpary `(,<WINDOW*>) 'int)

  ;; getmouse(3)
  (define-c-function has-mouse '() 'bool)
  (define-c-function getmouse `(,<MEVENT*>) 'int)
  (define-c-function ungetmouse `(,<MEVENT*>) 'int)
  (define-c-function %mousemask `(,mmask_t (,mmask_t *)) mmask_t)
  (define (mousemask newmask)
    (let* ([oldmask (make-c-array-handle mmask_t 1)]
           [actual (%mousemask newmask oldmask)])
      (values actual (native-aref oldmask 0))))
  (define-c-function wenclose `(,<WINDOW*> int int) 'bool)
  (define-c-function %wmouse-trafo `(,<WINDOW*> int* int* bool) 'bool)
  (define (mouse-trafo y x to-screen?) (wmouse-trafo stdscr y x to-screen?))
  (define (wmouse-trafo win y x to-screen?)
    (let ([py (make-c-array-handle 'int 1)]
          [px (make-c-array-handle 'int 1)])
      (set! (native-aref py 0) y)
      (set! (native-aref px 0) x)
      (if (%wmouse-trafo win px py to-screen?)
        (values (native-aref py 0) (native-aref px 0))
        (values #f #f))))
  (define-c-function mouseinterval '(int) 'int)

  ;; getstr(3)
  ;; For safety, we always call length-limited version.
  ;; The procedures return a string on success, #f on error.
  (define-constant GETSTR_BUFSIZ 1024)
  (define-c-function %wgetnstr `(,<WINDOW*> char* int) 'int)
  (define-c-function %mvwgetnstr `(,<WINDOW*> int int char* int) 'int)
  (define (%call-with-buffer fn len)
    (let* ([buf (make-native-handle (native-type 'char*) (make-u8vector len))]
           [r (fn buf len)])
      (and (eqv? r OK)
           (c-char*->string/shared buf))))

  (define (getstr) (wgetstr stdscr))
  (define (getnstr len) (wgetnstr stdscr len))
  (define (mvgetstr y x) (mvwgetstr stdscr y x))
  (define (mvgetnstr y x len) (mvwgetnstr stdscr y x len))
  (define (wgetstr win)
    (%call-with-buffer (cut %wgetnstr win <> <>) GETSTR_BUFSIZ))
  (define (wgetnstr win len)
    (%call-with-buffer (cut %wgetnstr win <> <>) len))
  (define (mvwgetstr win y x)
    (%call-with-buffer (cut %mvwgetnstr win y x <> <>) GETSTR_BUFSIZ))
  (define (mvwgetnstr win y x len)
    (%call-with-buffer (cut %mvwgetnstr win y x <> <>) len))

  ;; getyx(3)
  ;; Instead of set!ting to the x/y var, we return 2 values.
  ;; Note that Y is the first value, reflecting the name of functions.
  (define (getyx win) (values (getcury win) (getcurx win)))
  (define (getbegyx win) (values (getbegy win) (getbegx win)))
  (define (getmaxyx win) (values (getmaxy win) (getmaxx win)))
  (define (getparyx win) (values (getpary win) (getparx win)))

  ;; getwin(3)
  (define-c-function %unctrl `(,chtype) <c-string>)
  (define (unctrl c) (%unctrl (->chtype c)))
  ;; wunctrl - need wchar_t, cchar_t
  (define-c-function keyname '(int) <c-string>)
  ;; key_name - need wchar_t
  (define-c-function filter '() 'void)
  (define-c-function nofilter '() 'void)
  (define-c-function use-env `(bool) 'void)
  (define-c-function %putwin `(,<WINDOW*> ,<FILE*>) 'int)
  (define (putwin win port)
    (let1 fp (port->FILE* port :close-original #f)
      (unwind-protect (%putwin win fp)
        (close-FILE* fp))))
  (define-c-function %getwin `(,<FILE*>) <WINDOW*>)
  (define (getwin port)
    (let1 fp (port->FILE* port :close-original #f)
      (unwind-protect (%getwin fp)
        (close-FILE* fp))))
  (define-c-function delay-output `(int) 'int)
  (define-c-function flushinp '() 'int)

  ;; is_cleared(3)
  (define-c-function is-cleared `(,<WINDOW*>) <c-bool>)
  (define-c-function is-idcok `(,<WINDOW*>) <c-bool>)
  (define-c-function is-idlok `(,<WINDOW*>) <c-bool>)
  (define-c-function is-immedok `(,<WINDOW*>) <c-bool>)
  (define-c-function is-keypad `(,<WINDOW*>) <c-bool>)
  (define-c-function is-leaveok `(,<WINDOW*>) <c-bool>)
  (define-c-function is-nodelay `(,<WINDOW*>) <c-bool>)
  (define-c-function is-notimeout `(,<WINDOW*>) <c-bool>)
  (define-c-function is-scrollok `(,<WINDOW*>) <c-bool>)
  (define-c-function is-syncok `(,<WINDOW*>) <c-bool>)
  (define-c-function %wgetparent `(,<WINDOW*>) <WINDOW*>)
  (define (wgetparent win)
    (let1 p (%wgetparent win)
      (if (null-pointer-handle? p) #f p)))
  (define-c-function %wgetscrreg `(,<WINDOW*> int* int*) 'int)
  (define (wgetscrreg win)
    (let* ([ptop (make-c-array-handle 'int 1)]
           (pbottom (make-c-array-handle 'int 1))
           [r (%wgetscrreg win ptop pbottom)])
      (if (= r OK)
        (values (native-aref ptop 0) (native-aref pbottom 0))
        (values #f #f))))

  ;; move(3)
  (define (move y x) (wmove stdscr y x))
  (define-c-function wmove `(,<WINDOW*> int int) 'int)

  ;; printw(3)
  (define-c-function printw `(,<c-string> ...) 'int)
  (define-c-function wprintw `(,<WINDOW*> ,<c-string> ...) 'int)
  (define-c-function mvprintw `(int int ,<c-string> ...) 'int)
  (define-c-function mvwprintw `(,<WINDOW*> int int ,<c-string> ...) 'int)
  ;; vwprintw, vw_printw - no va_list

  ;; scr_dump(3)
  (define-c-function scr-dump `(,<c-string>) 'int)
  (define-c-function scr-restore `(,<c-string>) 'int)
  (define-c-function scr-init `(,<c-string>) 'int)
  (define-c-function scr-set `(,<c-string>) 'int)

  ;; start_color(3)
  (define-c-function start-color '() 'int)
  (define-c-function init-pair `(short short short) 'int)
  (define-c-function init-color `(short short short short) 'int)
  (define-c-function has-colors '() 'bool)
  (define-c-function can-change-color '() 'bool)
  (define-c-function %color-content '(short short* short* short*) 'int)
  (define (color-content color)
    (let* ([pr (make-native-handle (make-c-pointer-type <short>))]
           [pg (make-native-handle (make-c-pointer-type <short>))]
           [pb (make-native-handle (make-c-pointer-type <short>))]
           [r (%color-content color pr pg pb)])
      (if (eqv? r ERR)
        (values #f #f #f)
        (values (native* pr) (native* pg) (native* pb)))))
  (define-c-function %pair-content `(short short* short*) 'int)
  (define (pair-content cpair)
    (let* ([pfg (make-native-handle (make-c-pointer-type <short>))]
           [pbg (make-native-handle (make-c-pointer-type <short>))]
           [r (%pair-content cpair pfg pbg)])
      (if (eqv? r ERR)
        (values #f #f)
        (values (native* pfg) (native* pbg)))))
  )
