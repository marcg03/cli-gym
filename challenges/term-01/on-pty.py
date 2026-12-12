# Runs a command on a new pseudo-terminal, as its controlling terminal, types
# the given keys into it one group at a time, and reports how it ended.
#   python3 on-pty.py OUTFILE KEYS... -- COMMAND...
# KEYS take Python escapes: '\r' is Enter, '\x03' Ctrl-C. The program's output
# goes to OUTFILE; stdout gets: rc=N echo=0|1 icanon=0|1
import fcntl, os, pty, select, subprocess, sys, termios, time

i = sys.argv.index("--")
outfile, keys, cmd = sys.argv[1], sys.argv[2:i], sys.argv[i + 1:]
master, slave = pty.openpty()

def own_terminal():
    os.setsid()
    fcntl.ioctl(0, termios.TIOCSCTTY, 0)

p = subprocess.Popen(cmd, stdin=slave, stdout=slave, stderr=slave,
                     preexec_fn=own_terminal, close_fds=True)
out = b""
def drain(seconds):
    global out
    end = time.time() + seconds
    while time.time() < end:
        if select.select([master], [], [], 0.05)[0]:
            try:
                out += os.read(master, 4096)
            except OSError:
                return

drain(0.5)
for k in keys:
    os.write(master, k.encode().decode("unicode_escape").encode("latin-1"))
    drain(0.3)
try:
    rc = p.wait(timeout=5)
except subprocess.TimeoutExpired:
    p.kill()
    rc = "timeout"
drain(0.2)
lflag = termios.tcgetattr(slave)[3]
open(outfile, "wb").write(out)
print(f"rc={rc} echo={int(bool(lflag & termios.ECHO))} icanon={int(bool(lflag & termios.ICANON))}")
