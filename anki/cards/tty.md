# The tty layer

## tty
What is a tty in Linux today?
---
The kernel's terminal device: a character device (`/dev/tty1`, `/dev/ttyS0`,
`/dev/pts/3`) that carries bytes between programs and a terminal, which can be a
serial line, a virtual console on the screen or a pseudo-terminal. The name
comes from teletypes, the printing terminals Unix started on.

## line-discipline
What does the line discipline do?
---
It sits between the terminal driver and the programs reading the tty (Linux's
default is N_TTY). It echoes what you type, edits the line before a program
gets it, turns Ctrl-C, Ctrl-Z and Ctrl-\ into signals for the foreground
process group, and translates CR and NL.

## termios
Where are a tty's settings kept, and how do you change them?
---
In the kernel, per tty, as a `struct termios`: input, output, control and local
flags plus the special characters. Programs use `tcgetattr` and `tcsetattr`;
from the shell, `stty` reads and changes them. POSIX.

## canonical
What is canonical (cooked) mode?
---
The line discipline collects input into lines: a program's `read()` gets
nothing until Enter, and the kernel itself handles erase, werase and kill on
the line. The `icanon` flag. `cat` with no arguments runs in it.

## noncanonical
What changes when a program turns off canonical mode (`-icanon`)?
---
`read()` returns bytes as they arrive (after MIN bytes or TIME tenths of a
second), with no line editing by the kernel. Signals, echo and output
processing stay as they are. Full-screen programs and line editors use it.

## raw (medium)
What does `stty raw` turn off that `stty -icanon` keeps?
---
Raw also turns off signal keys (`-isig`, so Ctrl-C is just byte 3), CR to NL on
input (`-icrnl`), flow control (`-ixon`) and output processing (`-opost`). Bytes
pass through untouched in both directions.

## echo
Who shows the characters you type?
---
The line discipline echoes them back to the terminal when the `echo` flag is on.
Password prompts turn it off. Readline, editors and other full-screen programs
turn it off too and draw the line themselves.

## readline-vs-kernel (medium)
At a bash prompt, who edits the line you type: the kernel or bash?
---
Bash, through readline: it switches the tty to noncanonical mode with echo off
while you type, and back to your settings to run the command. In `cat` or a
`read` without readline, the kernel's canonical mode edits the line, with only
erase, werase and kill.

## signal-keys
Which signals do Ctrl-C, Ctrl-\ and Ctrl-Z send, and who sends them?
---
SIGINT (intr), SIGQUIT with a core dump (quit) and SIGTSTP (susp), sent by the
line discipline to the whole foreground process group, only while `isig` is on.
`stty -a` shows which keys they are.

## eof
What does Ctrl-D do?
---
It sends no character and no signal: the line discipline hands the pending
input to `read()` right away. On an empty line that read returns 0 bytes, which
programs take as end of file. In canonical mode only.

## edit-keys
What do erase, werase and kill do in canonical mode, and on which keys?
---
erase deletes the last character (Backspace, sending `^?` or `^H`), werase the
last word (`^W`), kill the whole line (`^U`).

## lnext
What does Ctrl-V do at a terminal?
---
lnext (literal next): the next key goes in as a plain character, so `Ctrl-V
Ctrl-C` types byte 3 instead of interrupting, and `Ctrl-V Tab` a real Tab.
Readline honors it too.

## flow-control
Why does Ctrl-S freeze a terminal?
---
Software flow control (XON/XOFF, the `ixon` flag): Ctrl-S (stop) tells the tty to
pause output, Ctrl-Q (start) resumes it. `stty -ixon` frees both keys, for
example for bash's forward history search.

## crnl
What do the `icrnl` and `onlcr` flags do?
---
Enter sends CR (`^M`); `icrnl` turns it into NL on input, so programs see `\n`.
Programs print NL; `onlcr` turns it into CR NL on output so the cursor goes back
to the first column. Without `onlcr` output looks like a staircase.

## winsize
How does a program learn the size of its terminal?
---
The kernel keeps rows and columns per tty: the `TIOCGWINSZ` ioctl reads them.
The terminal emulator or sshd sets them with `TIOCSWINSZ`, which also sends
SIGWINCH to the foreground process group. `stty size` prints them; `$LINES` and
`$COLUMNS` are only shell variables.

## sigwinch
What tells a full-screen program that the window was resized?
---
SIGWINCH, from the kernel when the window size of its tty changes. The program
then reads the new size and redraws. POSIX since 2024, long common.

## tostop (medium)
Can a background job write to the terminal?
---
Yes by default. With `stty tostop` it gets SIGTTOU and stops instead (`Stopped
(tty output)`). Reading the terminal, or changing its settings, from the
background always stops the job, with SIGTTIN or SIGTTOU.

## dev-tty
What is `/dev/tty`?
---
The controlling terminal of whichever process opens it. Programs open it to
prompt you (ssh, sudo, gpg passwords) even when stdin and stdout are redirected.
Fails with ENXIO for a process with no controlling terminal.

## dev-console (medium)
What is `/dev/console`?
---
The device userspace opens to reach the kernel's preferred console: early boot
programs, init and systemd's boot status write there. It is the last device
named with `console=` on the kernel command line (`tty0`, `ttyS0`), or the
VT console by default. Kernel messages themselves go to every enabled console,
not only this one; `/proc/consoles` lists them (`C` marks `/dev/console`).

## serial
What are `/dev/ttyS0`, `/dev/ttyUSB0` and `/dev/ttyACM0`?
---
Serial ports: a built-in UART, a USB serial adapter and a USB modem-class device
(many microcontroller boards). Each is a tty with a line discipline, so `stty
-F /dev/ttyS0 115200` sets its speed.

## backends (medium)
Are all ttys backed by a UART? What drives each kind?
---
No. One tty core, several drivers behind it:

- `ttyS0`: a UART (on x86 the `8250` driver, also what qemu emulates).
- `ttyUSB0`: a USB-to-serial chip (FTDI, CP210x, CH340) with its own UART,
  driven by `usbserial` drivers.
- `ttyACM0`: the `cdc_acm` driver, USB's modem class; a microcontroller with
  native USB often has no UART on that link at all.
- `tty1`..`tty63`: the kernel's VT code, keyboard in, framebuffer out.
- `/dev/pts/N`: the pty driver, the other end held by a userspace program.

The shared core and line discipline (echo, line editing, Ctrl-C to SIGINT)
are the same for all, so `stty` works on each. All of it is kernel side,
except the program holding a pty's master.

## usb-serial (medium)
What is a `ttyUSB` device, and what happens when you set its baud rate?
---
A UART reached over USB: an adapter chip (FTDI, CP210x, CH340, PL2303) with
USB on one side and a real UART on the other (TX, RX, GND pins to a board's
debug header). A driver for that vendor's own protocol (`ftdi_sio`, `cp210x`,
`ch341`, `pl2303`) presents it as `ttyUSB0`. `stty` or `screen` set speed
through the tty layer; the driver turns it into a vendor USB control request
and the chip reprograms its UART. All kernel side.

## acm-baud (medium, react)
On a `ttyACM0` board, every baud rate gives the same clean output. On a
`ttyUSB0` adapter, the wrong one gives garbage. Why?
---
`ttyACM` is the standard USB modem class (CDC-ACM), one generic driver,
`cdc_acm`. It sends the line settings as a standard `SET_LINE_CODING`
request, but a microcontroller with native USB has no UART on that link and
ignores them. A `ttyUSB` chip drives a real UART, so both ends must agree.
Some ACM devices are themselves USB-to-UART bridges (an Arduino Uno's USB
chip, debug probes); there the baud rate matters again.

## ptmx
How is a pseudo-terminal created?
---
Opening `/dev/ptmx` makes a new pair and returns the master side; after
`grantpt` and `unlockpt`, the slave appears as `/dev/pts/N` (`ptsname`). In C:
`posix_openpt` or `openpty`. The `devpts` file system holds the slaves.

## pty-users
Which programs hold the master side of a pty?
---
Terminal emulators (foot, xterm), sshd, tmux and screen (one pty per pane),
`script`, expect. Each layer adds a pty: in tmux in foot, foot holds one and
tmux holds one per pane, and the shell sits on the pane's.

## isatty
How does a program know it writes to a terminal?
---
`isatty(fd)`, true when the fd is a tty (in shell: `[ -t 1 ]`). `ls`, `grep
--color=auto` and `git` pick colors and layout by it, and stdio line-buffers a
terminal but fully buffers a pipe or file.

## buffering (medium)
Why does `prog | grep x` show nothing for a while, though `prog` alone prints at once?
---
stdio buffers fully when stdout is not a terminal, flushing every few KiB. Fix
with the program's own flag (`grep --line-buffered`, `python -u`), `stdbuf -oL`,
or by giving it a pty (`script -qc`, `unbuffer`).

## stty-g
How do you save a tty's settings and put them back later?
---
`saved=$(stty -g)` prints them in a form stty reads back; `stty "$saved"`
restores them. Scripts that change the terminal restore it in a `trap ... EXIT`.

## sane
What does `stty sane` do, and when do you need it?
---
It sets every flag and special character back to reasonable defaults: echo,
canonical mode, signals, CR/NL translation. After a program crashed and left the
terminal raw or without echo. If Enter doesn't work, end the line with Ctrl-J.

## ssh-pty (medium)
When does ssh give the remote command a pty?
---
For an interactive login, not for `ssh host cmd`, so programs there see no
terminal. `ssh -t` forces one (needed for `sudo`, `top`, `tmux` remotely), `-T`
disables it; `RequestTTY` in ssh_config. The pty request carries TERM and the
window size.
