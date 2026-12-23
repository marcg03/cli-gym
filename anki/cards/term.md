# Terminals: terminfo, escape sequences, keyboard, locale

## emulator-vs-shell
What does the terminal emulator do, and what does the shell do?
---
The emulator (foot) draws the screen, decodes escape sequences, turns key
presses into bytes and keeps the scrollback; it holds the master side of a pty.
The shell (bash) is just a program reading and writing the other side. Fonts,
colors and copy-paste are the emulator's; prompt and history the shell's.

## term
What is `$TERM`?
---
The name of the terminal type, which programs look up in the terminfo database
to learn what the terminal can do. The emulator sets it (foot: `foot`), ssh
passes it to the server, tmux sets its own (`tmux-256color`) inside.

## terminfo
What is terminfo?
---
A database of terminal descriptions, one compiled entry per terminal type,
listing its capabilities: how to clear the screen, move the cursor, set colors,
what keys send. ncurses, `tput` and most full-screen programs read it.

## capabilities
What are the three kinds of terminfo capabilities?
---
Booleans (`am`: automatic margins), numbers (`colors#256`, `cols#80`) and
strings (`clear=\E[H\E[2J`, `setaf`, `kcuu1` for the Up key).

## search-order (medium)
Where does ncurses look for a terminfo entry, in order?
---
`$TERMINFO`, then `~/.terminfo`, then each folder of `$TERMINFO_DIRS`, then the
built-in folder (`/usr/share/terminfo`; on NixOS, TERMINFO_DIRS points at
`/run/current-system/sw/share/terminfo`). Entries sit in a folder named after
their first letter: `f/foot`.

## unknown-terminal (react)
A program says `unknown terminal type` or `Error opening terminal: xterm-kitty`. What happened?
---
TERM names an entry this machine's terminfo doesn't have, typically after ssh
from a newer terminal. Install the entry (`infocmp -x xterm-kitty | ssh host --
tic -x -`, which lands in `~/.terminfo`), or fall back to a known type such as
`TERM=xterm-256color`.

## termcap (medium)
What is termcap?
---
The older database terminfo replaced: one text file, `/etc/termcap`, with
two-letter capability names (`cl` for clear). ncurses still answers the termcap
API from terminfo.

## colorterm
What is `$COLORTERM`?
---
A variable the emulator sets to `truecolor` (or `24bit`) to say it takes 24-bit
RGB colors, which terminfo had no standard way to say. Programs such as helix,
tmux and neovim check it. ssh and sudo drop it unless configured to pass it.

## color-depths
What are the three color escapes a terminal may support?
---
16 colors: SGR 30-37 and 90-97 (foreground), 40-47 and 100-107 (background).
256 colors: `ESC[38;5;Nm`. 24-bit: `ESC[38;2;R;G;Bm`. Use 48 instead of 38 for
the background.

## rgb-cap (medium)
How can terminfo itself say a terminal does 24-bit color?
---
With the extended capability `RGB` (ncurses) or tmux's older `Tc`, or by a
`-direct` entry like `foot-direct`, whose `colors` is 16777216. Plain `foot`
says 256 and relies on COLORTERM.

## ecma-48
Which standard defines terminal escape sequences?
---
ECMA-48 (also ANSI X3.64 and ISO 6429): control characters, CSI sequences and
SGR. The DEC VT100 made it common; xterm's extensions (OSC, private modes)
are the de facto standard for the rest.

## c0
Which control characters should you know by number?
---
BEL 7 (`\a`), BS 8, HT 9 (Tab), LF 10 (`\n`), CR 13 (`\r`), ESC 27 (`\e`,
`\033`, `^[`). Caret notation: Ctrl plus the letter 64 above, so `^[` is ESC
and `^M` is CR.

## csi
What is a CSI sequence?
---
Control Sequence Introducer: `ESC [`, numeric parameters separated by `;`, then
a final letter. `ESC[2J` clears the screen, `ESC[H` homes the cursor,
`ESC[5;10H` moves it to row 5 column 10, `ESC[K` erases to the end of the line.

## sgr
What do SGR 0, 1, 2, 3, 4, 7, 39 and 49 do?
---
`ESC[...m`, Select Graphic Rendition: 0 reset, 1 bold, 2 dim, 3 italic, 4
underline, 7 reverse video, 39 default foreground, 49 default background.

## osc
What is an OSC sequence, and how does it end?
---
Operating System Command: `ESC ]` number `;` text, ended by BEL (`\a`) or ST
(`ESC \`). It talks to the emulator rather than drawing: titles, colors,
clipboard, links, working directory.

## osc-title
Which OSC sets the window title?
---
`ESC]2;title BEL` (OSC 0 sets the icon name too). Shells put it in the prompt
to show the current directory or command.

## osc-7
What is OSC 7 for?
---
The shell reports its working directory as a URL, `ESC]7;file://host/path ST`,
so the emulator can open new windows or tabs there (foot: Ctrl+Shift+N).

## osc-8
How does a program print a clickable link?
---
OSC 8: `ESC]8;;URL ESC\` then the visible text then `ESC]8;; ESC\`. Used by
`ls --hyperlink`, gcc diagnostics, systemd.

## osc-52
What is OSC 52 for?
---
Setting (and, if allowed, reading) the emulator's clipboard: `ESC]52;c;BASE64
ESC\`. It works through ssh and tmux, since it is just output, so a remote
editor can copy to your local clipboard.

## osc-133 (medium)
What are OSC 133 marks?
---
Semantic prompt marks the shell prints: `133;A` before the prompt, `133;C`
before command output, `133;D;status` at the end. Emulators use them to jump
between prompts (foot: Ctrl+Shift+Z/X) and select or pipe the last output.

## dcs (medium)
What is a DCS sequence used for?
---
Device Control String, `ESC P ... ESC \`: longer payloads such as sixel images,
tmux passthrough (`ESC Ptmux;...`) and capability queries (XTGETTCAP).

## private-modes
What are `ESC[?Nh` and `ESC[?Nl`?
---
Set and reset DEC private mode N (DECSET, DECRST): `?25` shows or hides the
cursor, `?1049` the alternate screen, `?2004` bracketed paste, `?1000` mouse
reporting.

## alternate-screen
What is the alternate screen?
---
A second screen without scrollback that full-screen programs (less, vim, htop)
switch to (`ESC[?1049h`, terminfo `smcup`) and leave on exit (`rmcup`), which
brings your shell's screen back untouched.

## bracketed-paste
What is bracketed paste?
---
With mode 2004 on, the emulator wraps pasted text in `ESC[200~` and `ESC[201~`,
so the shell or editor knows it was pasted: newlines in it don't run commands
and editors don't auto-indent it. Readline turns it on
(`enable-bracketed-paste`).

## mouse (medium)
How do programs get mouse events from a terminal?
---
They turn on mouse reporting: `?1000` clicks, `?1002` drags, `?1003` all motion,
with `?1006` for the SGR encoding (no 223-column limit). Hold Shift to select
text with the mouse anyway.

## cursor-shape
How does a program change the cursor shape?
---
DECSCUSR, `ESC[N q`: 1 or 2 block, 3 or 4 underline, 5 or 6 bar (odd numbers
blink, 0 is the default). Editors switch to a bar in insert mode.

## app-cursor-keys (medium)
Why does the Up key send `ESC[A` in one program and `ESC OA` in another?
---
Application cursor keys mode (DECCKM, `?1`, terminfo `smkx`): full-screen
programs turn it on and arrows then send `ESC O A`. terminfo's `kcuu1` is the
form in that mode.

## legacy-keys
Why can't a terminal program tell Ctrl-I from Tab?
---
In the legacy encoding Ctrl plus a letter sends that letter's code minus 64,
so Ctrl-I is byte 9 (Tab), Ctrl-M is 13 (Enter), Ctrl-[ is 27 (Esc). Alt
sends ESC before the key, and Ctrl-Shift combinations are lost.

## esc-delay
Why do some programs wait after you press Esc?
---
Esc alone and the start of a key's escape sequence are the same byte, so the
program waits a moment to see if more follows: vim's `ttimeoutlen`, tmux's
`escape-time`, ncurses's `ESCDELAY`.

## kitty-keyboard (medium)
What is the kitty keyboard protocol?
---
An opt-in key encoding (`ESC[>Nu` turns it on) where every key and modifier
gets an unambiguous code, `ESC[code;mods u`: Ctrl-I differs from Tab, Esc from
Alt, and key releases can be reported. foot, kitty, ghostty, wezterm and
alacritty support it; helix and neovim use it.

## modify-other-keys (hard)
What is xterm's modifyOtherKeys?
---
xterm's older way to report modified keys unambiguously, `ESC[27;mods;code~`.
tmux's `extended-keys` uses it (or the kitty format) between tmux and programs.

## queries (medium)
How can a program ask the terminal what it is?
---
By writing a query and reading the answer from its input: Device Attributes
(`ESC[c`), XTVERSION (`ESC[>q`, foot answers its name and version), XTGETTCAP
(terminfo capabilities by name). tmux uses them to detect features.

## locale
What tells programs which character encoding the terminal uses?
---
The locale: `LC_ALL`, then `LC_CTYPE`, then `LANG`. With a UTF-8 locale
(`C.UTF-8`, `en_US.UTF-8`) programs emit and count UTF-8; in the plain `C`
locale many treat every byte above 127 as unprintable.

## locale-order
Which locale variable wins?
---
`LC_ALL` overrides everything, then each category (`LC_CTYPE`, `LC_COLLATE`,
`LC_TIME`...), then `LANG` as the default. `locale` prints the result.

## wcwidth
What is wcwidth?
---
The number of terminal columns a character takes: 0 for combining marks, 1 for
most, 2 for CJK and most emoji. Programs and the emulator must agree, or the
cursor and columns end up misplaced; older Unicode tables disagree on emoji.

## box-drawing
What are the characters in `└───` and `├───`, as printed by `tree`?
---
Box-drawing characters: ordinary Unicode text characters, U+2500 to U+257F,
made for drawing lines and tables. Each one reaches the edges of its cell, so
neighbours join into a continuous line. They are not graphics or escape
sequences: you can copy, grep and `sed` them like letters.

## box-names (medium)
How do the Unicode names of box-drawing characters work, for example `└`?
---
They say which way the arms point from the center: `└` is "light up and
right" (U+2514), `├` "light vertical and right" (U+251C), `─` "light
horizontal" (U+2500), `│` "light vertical" (U+2502). Other styles replace
"light": heavy `━`, double `═`.

## box-who-draws (medium)
Who draws the shape when a program prints `└`: the program, the kernel or the
terminal?
---
The program only writes the character's bytes. The terminal draws the shape:
in userspace for an emulator such as foot, in the kernel for a text VT
(Ctrl-Alt-F3), using the console font.

## box-history (medium)
How did text terminals draw boxes before Unicode?
---
- IBM PC: the shapes were in its 256-character set (code page 437), one byte
  each: `└` is byte `C0`.
- DEC VT100: a second character set, "special graphics". An escape sequence
  switches to it, and then `l q k x m j` show as `┌ ─ ┐ │ └ ┘`.

## acs (medium)
What are the terminfo capabilities `smacs`, `rmacs` and `acsc`?
---
The line-drawing character set: `smacs` switches to it (xterm: `ESC ( 0`),
`rmacs` switches back (`ESC ( B`), `acsc` maps each VT100 line-drawing letter
to the one this terminal uses. The set replaces lowercase letters and a few
symbols, not capitals or digits, so a terminal stuck in it shows a half
readable prompt.

## box-bytes (medium, react)
`printf '└───' | wc -c` says 12, not 4. Why?
---
`wc -c` counts bytes, and each box-drawing character is 3 bytes in UTF-8.
`wc -m` counts characters: 4 in a UTF-8 locale, but 12 in the `C` locale, where
every byte counts as one.

## box-tr (medium, react)
`printf '└───' | tr '─' '-'` prints 12 dashes. Why, and what works instead?
---
GNU tr works on bytes. `─` is the bytes `E2 94 80`, so all three map to `-`,
and `└` (`E2 94 94`) is built from the same bytes, so it is destroyed too.
`sed 's/─/-/g'` replaces the whole character: `└---`.

## box-c-locale (medium, react)
`grep '[[:print:]]'` finds the line `└───` in your shell, but not in a script
running with `LC_ALL=C`. Why?
---
In the `C` locale GNU grep knows only ASCII, so bytes above 127 are not
printable characters and the class matches none of them. Set a UTF-8 locale
(`LC_ALL=C.UTF-8`) for the command.

## reset-clear
What is the difference between `clear` and `reset`?
---
`clear` erases the screen (and the scrollback, with `E3`). `reset` reinitializes
the terminal: sends its reset strings (charset, modes, colors) and does `stty
sane`. Use reset when the terminal shows garbage or ignores keys.

## scrollback
Where does scrollback live?
---
In the emulator (or tmux, per pane), not in the tty or the shell. The alternate
screen has none, and `clear` may erase it.

## tmux-term
What should TERM be inside tmux?
---
`tmux-256color` (the default `default-terminal` in recent tmux), or
`screen-256color` on machines without it. Never the outer terminal's name: tmux
is the terminal the programs talk to.

## tmux-rgb
How does tmux learn that the outer terminal does 24-bit color?
---
From COLORTERM, from the terminal's own answer to a query, or from you:
`set -as terminal-features ',foot:RGB'` (older: `terminal-overrides
',*:Tc'`). Without it tmux maps colors down to 256.

## tmux-escape-time
Why does Esc lag in vim inside tmux, and what fixes it?
---
tmux waits `escape-time` ms after Esc to see if it starts a sequence (500 in
tmux before 3.5, 10 now). `set -s escape-time 10` (or 0).

## tmux-clipboard
How do programs in tmux reach your terminal's clipboard?
---
With OSC 52: `set -s set-clipboard on` lets programs set tmux's buffer and
passes it on to the outer terminal; `external` (the default) only lets tmux
itself send it.

## tmux-passthrough (medium)
What does tmux's `allow-passthrough` do?
---
Lets programs send sequences straight to the outer terminal, wrapped as `ESC
Ptmux; ... ESC \` (images, notifications). Off by default.
