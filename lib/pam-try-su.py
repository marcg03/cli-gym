# gym-try-su CALLER TARGET PASSWORD [COMMAND]
#
# Runs `su TARGET -c COMMAND` as the user CALLER on a fresh terminal, answers the
# password prompt with PASSWORD, prints what su printed and exits with su's
# status. The PAM drills' checks use it: su wants a terminal, and only a real
# su run by a normal user goes through every line of its PAM stack.
import os, pty, pwd, select, sys, time

caller, target, password = sys.argv[1:4]
command = sys.argv[4] if len(sys.argv) > 4 else "true"
su = os.environ.get("GYM_SU", "/run/wrappers/bin/su")
user = pwd.getpwnam(caller)

pid, fd = pty.fork()
if pid == 0:
    os.setgroups(os.getgrouplist(caller, user.pw_gid))
    os.setgid(user.pw_gid)
    os.setuid(user.pw_uid)
    os.chdir("/")
    env = {"PATH": "/run/wrappers/bin:/run/current-system/sw/bin:/usr/bin:/bin", "HOME": user.pw_dir,
           "USER": caller, "LOGNAME": caller, "TERM": "dumb"}
    os.execve(su, [su, target, "-c", command], env)

out = b""
answered = False
deadline = time.time() + 20
while time.time() < deadline:
    ready, _, _ = select.select([fd], [], [], 0.2)
    if ready:
        try:
            chunk = os.read(fd, 4096)
        except OSError:
            break
        if not chunk:
            break
        out += chunk
    if not answered and b"assword" in out:
        time.sleep(0.2)  # let su turn echo off first, which drops typed-ahead input
        os.write(fd, password.encode() + b"\n")
        answered = True
else:
    os.kill(pid, 9)

_, status = os.waitpid(pid, 0)
sys.stdout.write(out.decode(errors="replace").replace("\r", ""))
sys.exit(os.waitstatus_to_exitcode(status) if os.WIFEXITED(status) else 1)
