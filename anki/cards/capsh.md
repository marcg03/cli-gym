# capsh

## what
What is `capsh`?
---
libcap's capability shell wrapper: it changes capability state (`--drop`,
`--caps`, `--inh`, `--addamb`, `--user`, securebits), then runs a shell with
the arguments after `--`.

## print
What does `capsh --print` show?
---
The current process's capability sets (Current in text form, Bounding set,
Ambient set), securebits, and uid/gid/groups.

## decode
How do you read `CapEff: 0000000000000400` from `/proc/PID/status`?
---
`capsh --decode=0000000000000400` prints the names (`cap_net_bind_service`).
Each bit is one capability number.

## caps-text (medium)
What does `cap_net_raw,cap_chown+eip` mean?
---
libcap's text form: those capabilities in the effective, inheritable and
permitted sets. Used by `setcap`, `getcap`, `capsh --caps=`.
