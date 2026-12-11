# bubblewrap (bwrap)

## what
What is bubblewrap (`bwrap`)?
---
A small sandbox tool: it builds a new mount namespace from an empty root, adds
only the paths you name, optionally unshares other namespaces, then runs a
command. Flatpak and the gym's own sandbox runner use it.

## unprivileged (medium)
How can `bwrap` run without root?
---
Through an unprivileged user namespace, where it is "root" just long enough to
mount. Where those are disabled (some distros, sysctls or AppArmor rules), bwrap
must be setuid root instead, with fewer features.

## empty-root (medium)
What does a `bwrap` sandbox see if you pass no mount options?
---
Nothing: an empty tmpfs root. Every path the program needs (`/usr`,
`/nix/store`, `/etc/resolv.conf`...) must be bound in.

## bind-vs-ro-bind
`--bind` versus `--ro-bind` versus `--dev-bind`?
---
`--bind SRC DEST` read-write, `--ro-bind` read-only, `--dev-bind` also allows
device nodes. All are recursive. The `-try` variants skip a missing source.

## order (medium, react)
In what order does bwrap apply mount options?
---
In command-line order, each on top of the earlier ones. A `--tmpfs /home` after
`--bind /home/me/work ...` hides the bind: general mounts first, specific last.

## mount-types
What do `--dev /dev`, `--proc /proc`, `--tmpfs DIR` and `--mqueue DIR` mount?
---
A fresh minimal devtmpfs-like `/dev`, a procfs for the sandbox's PID namespace,
an empty tmpfs, and a POSIX message queue fs.

## dir-symlink (medium)
What do `--dir DIR`, `--symlink TARGET LINK` and `--chmod` do?
---
Create an empty folder, a symlink (like `--symlink usr/lib /lib`) or change a
mode inside the sandbox root, for building a filesystem layout from scratch.

## data-fds (hard)
What do `--file FD DEST`, `--ro-bind-data FD DEST` and `--bind-data` do?
---
Create DEST from the content read on file descriptor FD (writable, read-only),
so generated files and secrets never touch disk: `--ro-bind-data 3 /etc/passwd
3< <(getent passwd me)`.

## unshare
Which namespaces can `bwrap` unshare?
---
`--unshare-user`, `--unshare-ipc`, `--unshare-pid`, `--unshare-net`,
`--unshare-uts`, `--unshare-cgroup` (and `-try` variants for user and cgroup);
`--unshare-all` does all, `--share-net` gives the network back.

## pid-1 (medium)
Who is PID 1 in a `bwrap --unshare-pid` sandbox?
---
bwrap itself, as a tiny init that reaps zombies and passes on the exit status.
`--as-pid-1` makes the command PID 1 instead.

## tiocsti (medium)
Why does `--new-session` matter?
---
Without it the sandbox shares your terminal as its controlling tty and can push
keystrokes into your shell with the `TIOCSTI` ioctl (CVE-2017-5226).
`--new-session` calls `setsid` to cut that link.

## die-with-parent
What does `--die-with-parent` do?
---
Kills the sandbox (SIGKILL through `PR_SET_PDEATHSIG`) when the process that
started bwrap dies, so no sandboxed program outlives its launcher.

## env
How do you control a bwrap sandbox's environment?
---
It inherits yours. `--clearenv` empties it, `--setenv VAR VALUE` and
`--unsetenv VAR` adjust it, `--chdir DIR` sets the starting folder.

## caps (medium)
What capabilities does the sandboxed command keep?
---
Unprivileged: none. Started by root: root's, unless `--cap-drop ALL`
(`--cap-add CAP_X` gives some back).

## seccomp (hard)
How does bwrap apply a seccomp filter?
---
`--seccomp FD` loads a compiled BPF program read from file descriptor FD
(`--add-seccomp-fd` for several). bwrap has no policy language: Flatpak and
others generate the BPF with libseccomp.

## status-fds (hard)
What are `--info-fd FD` and `--json-status-fd FD`?
---
bwrap writes JSON there: the sandboxed process's PID (seen from outside) and,
for the status fd, its exit code, so a launcher can track the sandbox.

## nixos (medium, react)
Why does a bwrap recipe from Debian fail on NixOS with `execvp ... No such file
or directory`?
---
It binds `/usr`, `/bin` and `/lib`, but NixOS programs and their libraries live
in `/nix/store`, and `PATH` goes through `/run/current-system/sw/bin`: bind
those (or the program's closure).

## userns-disabled (medium, react)
`bwrap: setting up uid map: Permission denied` (or "No permissions to create
new namespace"). What's going on?
---
Unprivileged user namespaces are blocked on this system (Ubuntu's AppArmor
restriction, `kernel.unprivileged_userns_clone=0`, or
`user.max_user_namespaces=0`).
