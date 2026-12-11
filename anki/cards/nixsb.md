# The Nix build sandbox

## why
Why does Nix build in a sandbox?
---
So a build can only use its declared inputs: no stray files from the host, no
network, no other users' processes. Then the same derivation gives the same
result anywhere, and missing dependencies show up as failures.

## how (medium)
How is the Linux build sandbox made?
---
Namespaces: a new mount namespace with a fresh root holding only the inputs'
store paths and a few `sandbox-paths`, plus new PID, network (only `lo`), IPC
and UTS namespaces (hostname `localhost`), and a user namespace where the build
user appears as uid 1000 (`nixbld`). Builds run as `nixbld` users in a
cgroup.

## env (medium)
What environment does a builder start with?
---
Only the derivation's attributes plus a few fixed variables: `HOME=/homeless-shelter`,
`PATH=/path-not-set`, `TMPDIR` and `NIX_BUILD_TOP` (`/build`), `out` and other
outputs, `NIX_STORE`. Nothing from the user's shell.

## settings
`sandbox = true`, `false` and `relaxed`?
---
`true`: every build is sandboxed (the default on Linux). `false`: none is.
`relaxed`: sandboxed, except derivations with `__noChroot = true`.

## fod (medium)
Which derivations get network access in the sandbox?
---
Fixed-output derivations (`outputHash` set): the result is checked against
the hash anyway, so fetchers (`fetchurl`, `fetchgit`) may download.

## sandbox-paths (medium)
What are `sandbox-paths` and `extra-sandbox-paths`?
---
Host paths bound into every build sandbox, `/bin/sh` (a static busybox on
NixOS) by default. They are not inputs: changing them doesn't trigger
rebuilds, so they should hold only things that don't affect results (a GPU
driver, ccache).

## trusted (hard)
Who may change sandbox settings for a build?
---
Root and `trusted-users` (with the daemon); other users' `--option sandbox
false` is ignored with a warning. Being trusted is close to root: you can also
add binary caches and unsigned paths.

## impure-env (hard)
How can a build see a host environment variable on purpose?
---
`impureEnvVars = [ "http_proxy" ];` in a fixed-output derivation passes those
variables from the daemon or client. Ordinary derivations can't.

## macos (hard)
How does the Nix sandbox differ on macOS?
---
It uses the `sandbox-exec` profile language instead of namespaces, it is off by
default (`sandbox = false`), and derivations list allowed host paths in
`__impureHostDeps` and `__propagatedImpureHostDeps`.
