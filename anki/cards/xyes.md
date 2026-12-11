# Assume yes and overwrite across tools

## force
"Overwrite without asking" in each tool?
---
`rm -f`, `cp -f`, `mv -f`, `ln -f`, `gzip -f` (`gunzip -f`), `unzip -o`, `tar`
overwrites by default (`-k` keeps), `ssh-keygen` asks (no flag: `-f` is the
*file*), `git clean -f` (required), `git push -f`, `mkfs.ext4 -F`.

## yes
"Answer yes" in each tool?
---
`apt -y`, `dnf -y`, `pacman --noconfirm`, `gpg --batch --yes`, `parted -s`
(script mode), `cryptsetup -q` (skips the YES prompt), `fsck -y`, `nix
--accept-flake-config` (flake `nixConfig`), `yes | cmd` for anything else.

## no-clobber (medium)
"Never overwrite" in cp, mv, ln, and the shell?
---
`cp -n` / `mv -n` (coreutils 9.5+ prefer `--update=none`), `cp -i` / `mv -i`
ask, `ln` refuses by default, `set -o noclobber` makes `>` refuse existing
files (`>|` forces), `tar -k` keeps existing files, `unzip -n`.

## f-meanings (medium, react)
`-f` in rm, tar, tail, cut, sort, grep, ssh-keygen?
---
rm: force. tar: archive *file*. tail: follow. cut: fields. sort: fold case.
grep: read patterns from a *file*. ssh-keygen: the key *file*. Only a few tools
use `-f` for force.

## ln-n (medium, react)
`ln -sf new link` when `link` points to a folder?
---
ln follows the old link and creates `new` *inside* that folder. Add `-n`
(`--no-dereference`): `ln -sfn new link` replaces the link itself.
