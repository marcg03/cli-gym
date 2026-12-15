# ssh (OpenSSH)

## connect-options
Which ssh options pick where and as whom you connect?
---
- `user@host` or `-l user`; `-p PORT`; `-i KEYFILE`.
- `-4` / `-6`: IPv4 or IPv6 only.
- `-F FILE`: another config file; `-o Option=value`: any config option
  (`-o ConnectTimeout=5`).
- `-J jump1,jump2`: go through bastion hosts (ProxyJump).

## remote-command
What happens with the words after the host in `ssh host cmd args`?
---
ssh joins them with spaces into one string and the server runs it with the
user's login shell as `shell -c "string"`. Your quotes are used up by your
own shell first, so quote once more for the remote side:
`ssh host "ls 'my dir'"`. The shell there is non-interactive and not a
login shell, so `.profile` isn't read.

## exit-status
What exit status does `ssh host cmd` return?
---
The remote command's exit status (`ssh host 'exit 7'` gives 7), or 255 when
ssh itself failed (connection refused, authentication, host key). Scripts
can tell the two apart by that.

## tty
`-t`, `-tt` and `-T`: what do they do?
---
- With a command, ssh allocates no terminal: `ssh host tty` prints "not a
  tty". `-t` asks for one (for `sudo`, `top`, `vim`, `tmux attach`).
- `-tt` forces it even when your own stdin isn't a terminal (in a pipe).
- `-T` never allocates one (for `ssh -T git@github.com`).

## stdin (react)
Why does `while read h; do ssh "$h" uptime; done < hosts` stop after one host?
---
ssh forwards its stdin to the remote command, so the first ssh reads the
rest of `hosts`. `ssh -n` (stdin from /dev/null) fixes it. `-f` implies `-n`.

## background
What do `-N` and `-f` do?
---
- `-N`: no remote command, only the forwardings (`-L`, `-R`, `-D`).
- `-f`: go to the background after authenticating (after any password
  prompt). Together: `ssh -fN -L 8080:localhost:80 host`.
- `-o ExitOnForwardFailure=yes`: fail instead of running with a dead tunnel.

## forward-local
What does `ssh -L 8080:db.internal:5432 host` do?
---
Listens on your 127.0.0.1:8080 and carries each connection to `host`, which
connects to db.internal:5432 (a name resolved on host's side). `-L
0.0.0.0:8080:...` (or `-g`) lets other machines use your port.

## forward-remote
What does `ssh -R 9000:localhost:3000 host` do?
---
Listens on host's port 9000 and carries connections back to your
localhost:3000: exposes your local service on the server. The server binds
only its loopback unless sshd has `GatewayPorts yes` (or `clientspecified`).

## forward-dynamic
What does `ssh -D 1080 host` do?
---
Runs a SOCKS proxy on your port 1080; programs that use it reach anything
host can reach (`curl --socks5-hostname localhost:1080 http://intranet/`).
`-W host:port` instead pipes stdin/stdout to one address (used in
ProxyCommand).

## escapes (medium)
What are ssh's escape sequences?
---
Typed at the start of a line (after Enter), `~` then:
- `.` kill a hung connection.
- `^Z` suspend ssh; `&` background it while forwardings close.
- `C` command line to add forwardings (`-L 8080:localhost:80`).
- `#` list forwarded connections; `?` help; `~~` a literal `~`.
`-e none` turns escapes off (for binary data).

## verbose
How do you debug an ssh connection that fails?
---
`-v` (more with `-vv`, `-vvv`): which config lines matched, which keys were
offered and refused, where it stops. `-q` silences warnings. `-E FILE`
writes the log to a file. On the server: `journalctl -u sshd` or `sshd -d`
on another port.

## config-order (react)
How does ssh decide which config value wins?
---
First value obtained wins: command line `-o`, then `~/.ssh/config`, then
`/etc/ssh/ssh_config`, each read top to bottom. A later matching `Host`
block only fills in options still unset, so `Host *` goes at the end.
`ssh -G host` prints the final values without connecting.

## config-match (medium)
Which keywords structure ssh_config besides `Host`?
---
- `Host a b *.gym !bastion`: patterns on the name you typed (`*`, `?`, `!`).
- `Match host X user Y exec "cmd" final ...`: richer conditions; `Match
  final` applies after the rest.
- `Include ~/.ssh/config.d/*`: pull in more files (put it near the top).
- `%h` host, `%p` port, `%r` remote user, `%C` hash of them, in paths.

## config-common
Which ssh_config options do you use most?
---
`HostName`, `User`, `Port`, `IdentityFile`, `IdentitiesOnly yes`, `ProxyJump`,
`ForwardAgent`, `LocalForward 8080 localhost:80`, `ServerAliveInterval 30`
(keep NAT from dropping idle sessions), `ControlMaster auto` +
`ControlPath` + `ControlPersist 10m` (reuse one connection), `SetEnv`.

## known-hosts
What is known_hosts, and what does StrictHostKeyChecking choose?
---
`~/.ssh/known_hosts` maps host names to their host keys; ssh refuses a host
whose key changed (possible man in the middle). `StrictHostKeyChecking`:
`ask` (default: ask about new hosts), `accept-new` (add new ones, refuse
changed ones), `yes` (refuse unknown hosts), `no` (accept anything: avoid).

## host-key-changed (react)
ssh says `REMOTE HOST IDENTIFICATION HAS CHANGED!`. What now?
---
The server's key differs from known_hosts. Check why (reinstall, new IP,
or an attack) and compare the fingerprint another way. If it's legit,
`ssh-keygen -R host` removes the old entry (the error also names the line).
Don't disable checking.

## keyscan
What does ssh-keyscan do?
---
Fetches a server's public host keys without logging in, printed as
known_hosts lines: `ssh-keyscan -p 2222 -t ed25519 host >> known_hosts`. It
trusts whatever answers, so compare the fingerprints out of band. `-H`
hashes the names.

## key-types (medium)
Which key type should a new SSH key use?
---
`ed25519`: small, fast, safe, the default since OpenSSH 9.5. `rsa` only for
old systems (with `-b 4096`; 3072 is the default). `ecdsa` is fine but
nothing to prefer. `ed25519-sk` / `ecdsa-sk` keep the key on a FIDO token.
DSA is gone.

## keygen-make
Which ssh-keygen options shape a new key?
---
`-t TYPE`, `-b BITS` (RSA), `-C comment` (default user@host), `-f FILE`
(where; `.pub` goes next to it), `-N passphrase` (`-N ''` for none), `-a
ROUNDS` (KDF rounds against brute force), `-q` quiet.

## keygen-ops
Which ssh-keygen options act on an existing key?
---
- `-l -f key` fingerprint (`-E md5` old format), `-y -f key` public key from
  the private one.
- `-p -f key` change the passphrase, `-c -C new -f key` the comment.
- `-F host` / `-R host` / `-H`: find, remove, hash known_hosts entries.
- `-Y sign|verify|find-principals`: sign files, check signatures.
- `-s ca -I id -n principals -V +52w key.pub`: certificates; `-L` reads one.

## fingerprint
What does `SHA256:2kINMr...` mean, and how do you compare one?
---
A hash of the public key, base64 (the default since OpenSSH 6.8). `MD5:5b:29:...`
is the older form. `ssh-keygen -lf key.pub` prints `BITS FINGERPRINT COMMENT
(TYPE)`. ssh shows the server's when asking about a new host; compare it
with one from the admin or the provider's console.

## agent
What does ssh-agent do, and how do you use it?
---
It holds decrypted private keys in memory, so you type the passphrase once;
ssh asks it through the socket in `$SSH_AUTH_SOCK`. Start: `eval
"$(ssh-agent)"`. `ssh-add key` (`-t 1h` lifetime, `-c` confirm each use),
`ssh-add -l` list, `-L` public keys, `-d key` remove one, `-D` remove all.

## agent-forwarding (react)
What is the risk of `ssh -A` (ForwardAgent)?
---
Root (or anyone with your rights) on that server can use your agent socket
to log in elsewhere as you while you're connected. Prefer `-J` (ProxyJump):
the jump host only relays encrypted traffic and never sees your agent.

## too-many (react)
`Received disconnect: Too many authentication failures`. Why?
---
ssh offers every key in the agent (and default files) one by one, and the
server stops after `MaxAuthTries` (6). Set `IdentityFile` with
`IdentitiesOnly yes` for that host so only the right key is offered.

## permissions (react)
Which permissions does ssh insist on?
---
Client: private keys readable by you only (`600`), else "UNPROTECTED
PRIVATE KEY FILE" and the key is ignored. Server (`StrictModes`): `~`, `~/.ssh`
and `authorized_keys` not writable by group or others (`700` and `600`),
else key login silently fails (the reason is in the server log).

## authorized-keys
What can an authorized_keys line hold besides the key?
---
Options before the key type, comma separated: `restrict` (no forwarding,
no pty), `command="..."` (forced command), `from="10.0.0.0/8"`,
`no-port-forwarding`, `permitopen="host:port"`, `expiry-time="20271231"`,
`environment="X=1"`. Install keys with `ssh-copy-id -i key.pub user@host`.

## copy-tools
scp vs sftp vs rsync: when each?
---
- `scp -r -P PORT src host:dst`: quick copies (uses SFTP underneath since
  OpenSSH 9.0; note the capital `-P`).
- `sftp host`: interactive or batch (`-b file`) transfers, `ls`, `get`,
  `put`, `reget` to resume.
- `rsync -a -e 'ssh -p 2222' src/ host:dst/`: only changes, resumable,
  deletes with `--delete`.

## sshd-basics (medium)
What do you check first on an ssh server?
---
`/etc/ssh/sshd_config` (on NixOS `services.openssh.settings`), test it with
`sshd -t`, print the effective values with `sshd -T`. Key settings:
`PasswordAuthentication no`, `PermitRootLogin prohibit-password|no`,
`AllowUsers`, `Port`, `MaxAuthTries`. Logs: `journalctl -u sshd`.

## certs (hard)
Why use SSH certificates instead of authorized_keys?
---
A CA key signs user keys (`ssh-keygen -s ca -I id -n principals -V +1d`);
servers trust the CA once (`TrustedUserCAKeys`) instead of listing every
key, and certificates expire on their own. Host certificates
(`@cert-authority` in known_hosts) end the "unknown host" prompts.
