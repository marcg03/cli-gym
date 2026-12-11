# PAM

## what
What is PAM?
---
Pluggable Authentication Modules: a userspace library (`libpam`) that
programs like `login`, `sshd`, `su` and `sudo` call to ask "is this really
the user, and may they log in?". Each program's policy is a stack of modules
in `/etc/pam.d/<service>`, so it changes without recompiling the program.

## kernel-side (medium, react)
Does the kernel enforce "only with the right password" when `su` becomes root?
---
No. The kernel only lets a process with `CAP_SETUID` (root, or a setuid-root
binary like su) call `setuid`. Checking the password is su's choice, made in
userspace through PAM. A root process can become anyone without asking.

## login-chain (medium)
What does a login program do, in order, to turn a root process into your shell?
---
PAM `authenticate` (auth), `acct_mgmt` (account), `open_session` (session,
still as root), then NSS for uid, gid and groups, `initgroups`, `setgid`,
`setuid`, and `exec` of your shell. At logout it closes the session.

## steps
What are PAM's four management groups (steps), and what does each answer?
---
`auth`: are you who you say (password, key, token)? `account`: may you log
in now (expired, locked out, wrong host or time)? `password`: change the
credential. `session`: set up and tear down (limits, logind session, logs,
home).

## service-file
Where is the PAM stack of the program `sudo`, and what if it has none?
---
`/etc/pam.d/sudo`: the file name is the service name the program passes to
`pam_start`. A service without a file uses `/etc/pam.d/other` (usually
`pam_deny`). The old single-file form is `/etc/pam.conf`, with the service as
first column.

## line
What are the columns of a line in `/etc/pam.d/<service>`?
---
`step control module arguments`, as in `auth required pam_unix.so nullok`.
The module is a file name in the library's module directory or a full path.

## who-calls (medium)
Which programs call PAM, and with which service names?
---
`login` (consoles), `sshd` (if `UsePAM yes`), `su`, `sudo`, `passwd`,
`chsh`, display and console managers (`greetd`, `gdm`, `lightdm`), screen
lockers (`swaylock`), polkit's agent helper (`polkit-1`), `systemd-user` for
the user manager, `cron`, `runuser`.

## required
What does the control `required` do?
---
The module must succeed for the step to succeed, but a failure doesn't stop
the stack: the other lines still run, and the error is returned at the end.

## requisite
What does the control `requisite` do?
---
Like `required`, but a failure ends the stack at once and is returned. Later
lines (like the password prompt) never run.

## sufficient
What does the control `sufficient` do?
---
If it succeeds and no `required` line failed before it, the step succeeds at
once and the lines below are skipped. If it fails, the failure is ignored.

## optional
What does the control `optional` do?
---
Its result counts only if it is the only module of the step. Used for side
effects: logging, keyrings, motd.

## required-vs-requisite (medium, react)
Why do stacks use `required` rather than `requisite` for most checks?
---
`required` runs the whole stack anyway, so a user (or attacker) can't tell
which line failed or whether the account exists: the password is always asked.
`requisite` reveals it by stopping early.

## brackets (medium)
What does `[success=ok new_authtok_reqd=ok ignore=ignore default=bad]` mean?
---
The long form of a control: for each module result, an action. It is exactly
`required`. Actions: `ok`, `done` (succeed now, like sufficient), `bad`, `die`
(fail now), `ignore`, `reset`, or a number N.

## jump (medium)
What does the control `[success=1 default=ignore]` do?
---
On success, skip the next line (a number N skips N lines and counts as `ok`).
Any other result is ignored. Debian's `common-auth` uses it to jump over
`pam_deny` to `pam_permit`.

## sufficient-brackets (hard)
What are `sufficient` and `requisite` in bracket form?
---
`sufficient` = `[success=done new_authtok_reqd=done default=ignore]`;
`requisite` = `[success=ok new_authtok_reqd=ok ignore=ignore default=die]`;
`optional` = `[success=ok new_authtok_reqd=ok default=ignore]`.

## include (medium)
What is the difference between `include` and `substack`?
---
`auth include common-auth` pastes that file's `auth` lines in place: a `done`
or `die` there ends the whole stack. `substack` runs them as a child stack:
`done` and `die` end only the substack. Debian's `@include file` pastes every
step.

## dash (medium)
What does a leading dash mean in `-session optional pam_systemd.so`?
---
If the module file is missing, skip the line silently instead of logging an
error. Used for modules that may not be installed.

## unix
What does `pam_unix` do in each step?
---
`auth`: checks the password against `/etc/shadow`. `account`: expiry and
password aging. `password`: changes it (`yescrypt`, `sha512` options).
`session`: logs the session open and close.

## unix-chkpwd (hard)
How can `pam_unix` check your password when the program isn't root?
---
It runs the setuid helper `unix_chkpwd`, which can read `/etc/shadow` but
checks only the calling user's own password (screen lockers use it). On NixOS
it is `/run/wrappers/bin/unix_chkpwd`.

## deny-permit
What do `pam_deny` and `pam_permit` do?
---
`pam_deny` always fails, `pam_permit` always succeeds. Stacks end with
`pam_deny` after `sufficient` ways in, and `pam_permit` is the landing point
of a jump. A misplaced `sufficient pam_permit.so` lets everyone in.

## rootok
What does `pam_rootok` do, and where is it used?
---
Succeeds if the caller's real uid is 0. In `su` as `auth sufficient`, so root
can su to anyone without a password.

## wheel
What does `pam_wheel` do, and which options matter?
---
Succeeds only if the user is in the group `wheel` (or `group=NAME`).
`use_uid`: check the real uid of the caller, not the login name. `root_only`:
apply only when the target is root. `trust`: wheel members need no password.

## wheel-all-targets (medium, react)
`auth required pam_wheel.so use_uid` is in `/etc/pam.d/su`. Can bob, not in
wheel, still su to alice?
---
No: without `root_only`, `pam_wheel` refuses non-wheel callers for every
target user, not just root.

## succeed-if
What does `pam_succeed_if` do? Give two typical lines.
---
Tests account fields: `account required pam_succeed_if.so user notingroup
contractors`; `auth requisite pam_succeed_if.so uid >= 1000 quiet_success`
(no logins to system accounts). Fields: `user`, `uid`, `gid`, `shell`,
`home`; `ingroup`, `in`, `=~`.

## limits
What does `pam_limits` do, and from which files?
---
In `session`, sets resource limits (`setrlimit`) from `limits.conf` lines
`domain type item value`, as in `@dev hard nproc 200`, plus
`limits.d/*.conf`. Only new sessions get them; systemd services use
`LimitNOFILE=` instead.

## env
What does `pam_env` do?
---
Sets environment variables for the session from `/etc/security/pam_env.conf`
and `/etc/environment` (`readenv=0` turns that off). Per-user
`~/.pam_environment` is deprecated and off by default.

## faillock
What does `pam_faillock` do?
---
Counts failed logins per target user in `/run/faillock`: `preauth` refuses a
user with `deny=N` recent failures, `authfail` records one, `authsucc` clears
them; `unlock_time` ends the lock. Settings can live in
`/etc/security/faillock.conf`. It replaced `pam_tally2`.

## faillock-root (medium)
Does `pam_faillock deny=3` lock out root?
---
Not by default: root is exempt, which keeps an admin way in but leaves root
open to guessing. `even_deny_root` (with `root_unlock_time`) includes it.

## systemd
What does `pam_systemd` do?
---
In `session`, registers the login with `systemd-logind`: a session id
(`XDG_SESSION_ID`), the user's `user@UID.service` manager, `XDG_RUNTIME_DIR`
(`/run/user/UID`), and the session's cgroup scope.

## loginuid (medium)
What does `pam_loginuid` do, and is it kernel or userspace?
---
In `session`, writes the user's uid to `/proc/self/loginuid`. The kernel
keeps it across `su` and `sudo` and stamps it on audit records: the audit uid
(`auid`), who really logged in. Setting it is userspace policy, keeping it is
the kernel.

## audit (hard)
Besides syslog, where does libpam report every authentication?
---
To the kernel's audit subsystem over netlink (`op=PAM:authentication
grantors=pam_unix acct="bob" res=success`), when built with libaudit. They
land in `auditd`'s log or the journal (`_TRANSPORT=audit`).

## access
What does `pam_access` do, and what is a line of `access.conf`?
---
Allows or refuses logins by user and origin, usually in `account`. Line:
`+` or `-`, users (`(group)`, `ALL`, `EXCEPT`), origins (hosts, networks,
`LOCAL`, ttys): `-:ALL EXCEPT (wheel):ALL`. First match wins.

## time
What does `pam_time` do, and what is a line of `time.conf`?
---
Refuses access outside allowed times, in `account`. Line
`services;ttys;users;times`: `login;*;bob;Wk0900-1700` (weekdays 9 to 17),
`!` negates, `Al` all days, `Wd` weekend.

## securetty (medium)
What did `pam_securetty` do, and why is it mostly gone?
---
Allowed root logins only on terminals listed in `/etc/securetty`. With
ssh-only root policies and many terminal types, distributions dropped it;
`PermitRootLogin` and locked root passwords took its place.

## exec
What does `pam_exec` do?
---
Runs a program at that point of the stack, with `PAM_USER`, `PAM_RUSER`,
`PAM_RHOST`, `PAM_TTY`, `PAM_SERVICE` and `PAM_TYPE` in its environment.
`expose_authtok` gives the password on stdin in `auth`; `quiet`, `log=FILE`,
`seteuid`.

## exec-twice (medium, react)
`session optional pam_exec.so /usr/local/bin/notify` sends two messages per
login. Why?
---
A session line runs at open and again at close. Add `type=open_session`, or
test `$PAM_TYPE` in the script.

## nologin
What does `pam_nologin` do?
---
If `/etc/nologin` (or `/run/nologin`, made during shutdown) exists, refuses
every user but root and shows them its text. Without the module in the stack
the file does nothing: NixOS's stacks don't include it.

## mkhomedir
What does `pam_mkhomedir` do?
---
In `session`, creates the home directory from `/etc/skel` on first login, for
users from LDAP or SSSD that exist on no local disk. NixOS:
`security.pam.services.NAME.makeHomeDir`.

## u2f (medium)
What does `pam_u2f` do?
---
Authenticates with a FIDO2 security key: `auth sufficient pam_u2f.so` as a
way in without a password, or `required` next to `pam_unix` for two
factors. Keys are registered with `pamu2fcfg` in `~/.config/Yubico/u2f_keys`.
NixOS: `security.pam.u2f.enable`.

## other-modules (medium)
What do `pam_motd`, `pam_lastlog2`, `pam_keyinit`, `pam_umask` and `pam_shells` do?
---
Show the message of the day; record and show the last login; give the session
its own kernel session keyring; set the umask; refuse users whose shell isn't
in `/etc/shells`.

## items (medium)
What are PAM items, and which ones do modules read most?
---
Values the program sets on the PAM handle: `PAM_USER` (target),
`PAM_RUSER` (who asks), `PAM_RHOST` (remote host), `PAM_TTY`,
`PAM_SERVICE`, `PAM_AUTHTOK` (password, shared through `try_first_pass` and
`use_first_pass`).

## conversation (hard)
How does a module ask for a password when it has no idea whether it runs in
a terminal, a GUI or sshd?
---
Through the conversation function the program registers at `pam_start`: the
module sends prompts (echo on or off, info, error), the program shows them
however it can and returns the answers. `misc_conv` is the terminal one.

## sshd (medium)
With `UsePAM yes`, which PAM steps run for an ssh key login?
---
`account` and `session` only: sshd checks the key itself and skips PAM
`auth`. Restrictions meant for every login (access, nologin, time) belong in
`account`. `KbdInteractiveAuthentication` sends password prompts through PAM
`auth`.

## sudo-pam (medium)
Which part of `sudo` is PAM, and which is not?
---
PAM checks who you are (`auth`, your own password) and runs `account` and
`session`. Whether you may run the command as root is sudoers, read by sudo
itself.

## polkit-pam (medium)
When pkexec or a desktop dialog asks for your password, who checks it?
---
polkit's agent runs `polkit-agent-helper-1` (setuid), which authenticates
through the PAM service `polkit-1`. polkit's rules decide whether a password
is needed, PAM only checks it.

## pamtester-root (medium, react)
As root, `pamtester su alice authenticate` accepts any password. Why?
---
su's stack starts with `auth sufficient pam_rootok.so`, which only checks that
the caller is root, and pamtester runs as root. Test as a normal user, or use
a service without `pam_rootok` such as `login`.

## shadow-su-root (hard, react)
As root, `su alice` works although alice's account expired. Why?
---
`pam_rootok` skips `auth`, and shadow's su (NixOS's) prints the `account`
error with `(Ignored)` when the caller is root. A normal user gets "User
account has expired".

## locked-out (medium, react)
You broke `/etc/pam.d/sudo` and `su`. How do you avoid and recover from a PAM
lockout?
---
Avoid: keep a root shell open while editing, test from another one. Recover:
boot with `init=/bin/sh` or a rescue system, mount and fix the file. On
NixOS, boot the previous generation.

## logs
Where do PAM failures show up?
---
In syslog's `authpriv` facility, in the journal under the program's name:
`pam_unix(sudo:auth): authentication failure; logname= uid=1000 ... ruser=bob
rhost= user=bob`. `journalctl -t sudo`, `journalctl _COMM=sshd`.

## nixos-services
How does NixOS make `/etc/pam.d`?
---
From `security.pam.services.NAME`: each file is a link to
`/etc/static/pam.d/NAME` in the store, with full module paths and comments
naming each rule and its order. Options like `requireWheel`, `rootOK`,
`limits`, `startSession`, `makeHomeDir`, or `text` for a whole file.

## nixos-vanish (medium, react)
You fixed `/etc/pam.d/sshd` by hand on NixOS. What happens at the next
`nixos-rebuild switch`?
---
It is undone: activation links every file of `/etc/static` back into `/etc`,
replacing yours. Put the change in `security.pam.services.sshd` instead.

## nixos-rules (medium)
How do you add a line to a NixOS PAM stack without replacing its text?
---
`security.pam.services.NAME.rules.STEP.RULE = { order; control; modulePath;
args; settings; }`. Set `order` relative to a built-in rule, such as
`config.security.pam.services.NAME.rules.auth.unix.order + 10`, since the
numbers may change.

## nixos-store-config (hard, react)
On NixOS, `pam_limits.so` without arguments ignores `/etc/security/limits.conf`.
Why?
---
linux-pam is built with its config directory in the store, so the module's
default file is `/nix/store/...-linux-pam/etc/security/limits.conf`. Pass
`conf=/etc/...` (or `accessfile=`, `conffile=`), or use the NixOS options.

## distro-tools (medium)
Which tools write PAM stacks on Debian, Fedora and Arch?
---
Debian and Ubuntu: `pam-auth-update` writes the `common-*` files from
profiles in `/usr/share/pam-configs`. Fedora and RHEL: `authselect` writes
`system-auth` and `password-auth`. Arch: edit `system-auth` by hand. NixOS:
generated from options.
