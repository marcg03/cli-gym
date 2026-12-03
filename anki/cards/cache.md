# Nix binary caches

## what
What is a Nix binary cache (substituter)?
---
A store you download built paths from instead of building them: a folder or
web server of `.narinfo` files (one per store path) and compressed NARs.
Before building a path, Nix asks each substituter for it by its hash.

## default
Which binary cache does Nix use by default, and how does it trust it?
---
`https://cache.nixos.org`, filled by Hydra, NixOS's build farm. It trusts
paths signed by `cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=`
(the default `trusted-public-keys`).

## nar (medium)
What is a NAR, and what is a narinfo?
---
- **NAR** (Nix ARchive): one store path serialized as a single file, with
  no timestamps or owners, so its hash is deterministic.
- **narinfo**: the small text file a cache serves per path: StorePath, URL
  of the NAR, Compression, FileHash, NarHash, NarSize, References, Deriver,
  Sig.

## require-sigs (medium)
What does `require-sigs` do?
---
On by default: Nix accepts a path from a cache (or `nix copy`) only if it
is signed by a key in `trusted-public-keys`. Turning it off trusts any
cache that can answer, which is how unsigned paths get in.

## extra (medium, react)
You set `substituters = https://my.cachix.org` in nix.conf, and now
everything builds from source. Why?
---
Plain `substituters` replaces the list, so cache.nixos.org is gone. Use
`extra-substituters` (and `extra-trusted-public-keys`), which add to it.
On NixOS: `nix.settings.extra-substituters`.

## trusted-users (medium)
Through the daemon, who may add binary caches, and what can others use?
---
Users in `trusted-users` (root by default; often `@wheel`) may pass any
setting, so any cache. Other users may only use caches listed in
`trusted-substituters` by the admin. A trusted user is effectively root.

## trusted-substituters (hard)
What is the difference between `substituters` and `trusted-substituters`?
---
`substituters` are used by every build. `trusted-substituters` are only
allowed: an untrusted user may turn them on for their builds with
`--option extra-substituters`, but they are not used otherwise.

## priority (hard)
Two caches both have a path. Which one does Nix use?
---
The one with the lower `priority` number (cache.nixos.org has 40). A cache
sets it in its `nix-cache-info`; you can override it in the URL:
`https://my.cache?priority=30`.

## negative-ttl (hard, react)
You just pushed a path to your cache, but Nix still says it isn't there and
builds it. Why?
---
Nix remembers "not in this cache" answers for `narinfo-cache-negative-ttl`
seconds (1 hour by default) in `~/.cache/nix/binary-cache-v*.sqlite`. Wait,
pass `--option narinfo-cache-negative-ttl 0`, or delete that file.

## offline (medium)
How do you build without asking any binary cache (no network)?
---
`--offline` (or `--option substituters ''`): only what's already in the
store is used, and Nix doesn't try to download. `--option substitute false`
turns substitution off but still lets fixed-output fetches run.

## fallback (medium, react)
A cache lists a path but its NAR download fails. What decides whether Nix
builds it instead?
---
`fallback` (`--fallback`): if substitution fails, build from source. Recent
Nix versions fall back on their own when the cache doesn't have the NAR;
`--fallback` still matters when the download itself fails.

## connect-timeout (hard, react)
Every build hangs for a long time before starting, and you're on a train.
Which settings help?
---
`connect-timeout` (seconds to wait for each cache; default is the system's
TCP timeout) and `--offline`. An unreachable cache is retried per path.

## servers (medium)
Name ways to run your own binary cache.
---
- A folder or S3 bucket filled with `nix copy --to file://...` or `s3://...`.
- `nix-serve` or `harmonia`: serve a machine's /nix/store over HTTP.
- `attic`: self-hosted, multi-tenant, deduplicating.
- Cachix: hosted (`cachix push`, `cachix watch-exec`).

## remote-builders (medium)
What is the difference between a binary cache and a remote builder?
---
A cache only serves paths that are already built. A remote builder
(`builders`, `nix.buildMachines`) builds derivations for you over SSH,
then copies the results back. `builders-use-substitutes` lets the builder
fetch from caches itself.

## sign (medium)
How do you make paths you built acceptable to other machines' caches?
---
`nix key generate-secret --key-name NAME`, then sign: `nix store sign -k
secret.key -r PATH` (or `secret-key-files` in nix.conf to sign every
build). Others add the public key (`nix key convert-secret-to-public`) to
`trusted-public-keys`.
