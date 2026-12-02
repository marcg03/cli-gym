# gym open for key drills: runs a program on a terminal of its own and passes your
# keys to it, logging each read from your keyboard as one line of hex in a log.
# Ctrl-Z suspends everything, like any program (fg resumes and redraws).
# Usage: keylog.py LOG SHELL COMMAND
import os, pty, select, signal, sys, termios, tty, fcntl, struct

log_path, shell, command = sys.argv[1:4]
pid, child = pty.fork()
if pid == 0:
    os.execv(shell, [shell, "-c", command])

saved = termios.tcgetattr(0)

def copy_size(shrink=0):
    rows, cols, x, y = struct.unpack("HHHH", fcntl.ioctl(0, termios.TIOCGWINSZ, b"\0" * 8))
    fcntl.ioctl(child, termios.TIOCSWINSZ, struct.pack("HHHH", max(rows - shrink, 1), cols, x, y))

def resumed(*_):
    # Back from fg: raw keys again, and a size change makes the program redraw.
    tty.setraw(0)
    copy_size(shrink=1)
    copy_size()

signal.signal(signal.SIGWINCH, lambda *_: copy_size())
signal.signal(signal.SIGCONT, resumed)
tty.setraw(0)
copy_size()

with open(log_path, "a") as log:
    while True:
        try:
            ready, _, _ = select.select([0, child], [], [])
        except InterruptedError:
            continue
        if child in ready:
            try:
                data = os.read(child, 65536)
            except OSError:
                break  # the program quit
            if not data:
                break
            os.write(1, data)
        if 0 in ready:
            data = os.read(0, 1024)
            if not data:
                break
            if data == b"\x1a":  # Ctrl-Z: suspend the whole gym open job
                termios.tcsetattr(0, termios.TCSADRAIN, saved)
                os.kill(0, signal.SIGTSTP)
                continue
            log.write(data.hex() + "\n")
            log.flush()
            os.write(child, data)

termios.tcsetattr(0, termios.TCSADRAIN, saved)
_, status = os.waitpid(pid, 0)
sys.exit(os.waitstatus_to_exitcode(status))
