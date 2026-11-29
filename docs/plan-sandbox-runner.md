# Plan: an instant runner for file-only challenges

Status: built on claude/project-thread-qkwx8s (2026-11-29).

## The problem

Every challenge boots a qemu microVM, even a drill that only needs a few files plus
grep, sed and awk. That is a NixOS boot for a ten second exercise. Drills should start
instantly, while challenges that need a running system (services, mounts, a full
disk) keep the VM.

## Recommendation: a bubblewrap sandbox

`nix run .#grep-01-search` drops you into a shell that looks like the VM (root in
`/root`, the same tools, `gym task|check|answer`), but it is a bubblewrap sandbox
instead of a VM. It starts in milliseconds; the only wait left is flake evaluation.

Bubblewrap (`bwrap`) is what Flatpak uses. It builds a throwaway root from Linux
namespaces, needs no root and no daemon, and is one small package in nixpkgs.

## Options weighed

```
option             start    isolation            needs                  verdict
plain shell        instant  none                 nothing                too loose
bubblewrap         instant  own /, /root, no net user namespaces        pick this
systemd-nspawn     seconds  near VM              root (sudo), systemd   later, maybe
NixOS container    seconds  near VM              NixOS host, root       no
proot              instant  faked, via ptrace    nothing                fallback only
microVM (today)    ~10 s+   full kernel          KVM                    keep for machine
```

- Plain shell (a devShell, or a script that copies `start/` to a temp folder and runs
  bash): simplest, but the player sits in their own home with their own aliases,
  `rm -rf` reaches real files, and `/root` does not exist, so it stops looking like
  a server.
- Bubblewrap: as simple as the plain shell, plus a private filesystem. `/nix/store`
  is mounted read-only, `/root` and `/tmp` are empty tmpfs, the network is cut, and
  you appear as root (uid 0 mapped to your own user). Everything vanishes on exit,
  like the VM's fresh boot.
- systemd-nspawn or a NixOS container: real init and real services, so it could one
  day run the `machine` challenges faster than qemu. But it needs root, boots systemd
  (seconds, not milliseconds) and shares the host kernel, so a disk-full or mount
  challenge could touch the host. Not worth it for drills.
- proot: fakes the filesystem with ptrace. No requirements, but slow when a pipeline
  forks a lot, with odd corner cases. Only useful if user namespaces were off.

## Which runner a challenge gets

No new field. The rule is:

- A challenge with `machine` needs a real system: it runs in the microVM.
- A challenge without `machine` (only `files` and/or `start`) runs in the sandbox.

That covers every challenge today: the drills and sed-fix-config go to the sandbox;
deleted-file-disk-full, out-of-inodes, dns-broken and borked-nginx stay VMs. If a
file-only challenge ever needs the VM anyway (say it relies on chown or real users),
we add one optional field then, `vm = true;`, and not before.

The contract is unchanged: `title`, `task`, `answer`, `check`, `solution`, `files`,
`start`, `machine`. The same `default.nix` works for both runners.

## Flake outputs

```
nix run .#<id>         the sandbox if the challenge has no machine, else the VM
nix run .#<id>-vm      always the VM, for file-only challenges too
nix flake check        sandbox challenges: a plain build step, seconds, no VM
                       machine challenges: the NixOS test, as today
```

The self-test for a sandbox challenge becomes a `runCommand`: copy the starting
files to a work folder, assert the check fails, run solution.sh, assert it passes.
No VM and no KVM, so it also runs in the cloud and in CI.

## How the sandbox works

A small `lib/sandbox.nix` builds one script per challenge:

```
bwrap \
  --unshare-all --die-with-parent \
  --uid 0 --gid 0 --hostname gym \
  --ro-bind /nix/store /nix/store \
  --proc /proc --dev /dev --tmpfs /tmp --tmpfs /root \
  --ro-bind <generated etc> /etc \
  --symlink <bash>/bin/sh /bin/sh \
  --setenv PATH <base tools>/bin --setenv HOME /root \
  --chdir /root \
  <entry script>
```

The entry script copies `files` and `start` into `/root`, shows `gym task` and execs
bash. `exit` or Ctrl-D leaves. The generated `/etc` holds only a passwd and group
with root and a bashrc for the prompt, nothing from the host.

## Small changes to what exists

1. Move the base tool list (coreutils gnused gnugrep gawk ... tree) out of the guest
   config into one `baseTools` list in lib, used by both runners, so a drill sees the
   same tools in either.
2. Share the copy step (`files` and `start` into `/root`) between the VM's gym-setup
   service and the sandbox entry script.
3. `lib/gym.sh` prints "poweroff to leave"; make the leave hint a variable, so the
   sandbox says "exit to leave".
4. `lib/drill-check.sh` compares against `/root/$f`. Make it compare against the
   current folder (the runner already runs the check in `/root`), so the build-step
   self-test can run it anywhere. The other checks already use relative paths,
   except deleted-file-disk-full, which stays a VM.

## One thing to confirm on the X230

Bubblewrap needs unprivileged user namespaces. NixOS allows them by default. This
should print `0`:

```sh
nix shell nixpkgs#bubblewrap -c bwrap --unshare-user --uid 0 --ro-bind / / id -u
```

## Build order

One small commit each, on claude/challenges:

1. baseTools and the shared copy step (no behaviour change).
2. drill-check.sh compares the current folder; gym.sh leave hint.
3. lib/sandbox.nix and the `<id>` / `<id>-vm` outputs.
4. The runCommand self-test for sandbox challenges.
5. README: how to play, and the runner rule.
