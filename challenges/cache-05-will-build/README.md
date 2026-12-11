# Answer: Why it builds instead of fetching

```sh
nix build -f pkgs.nix app --dry-run
```

It lists "will be built" (here libpng-1.6 and app-1.0) and "will be fetched".
Legacy: `nix-build pkgs.nix -A app --dry-run`.

- libpng's recipe changed since the cache was filled, so its hash is new and
  the cache can't have it; app depends on it, so it changes too.
- Other reasons Nix builds locally: an untrusted key, a path Hydra hasn't
  built yet, `allowSubstitutes = false` (trivial builders), or no cache for
  your system.

**Remember:** `--dry-run` = what will be built vs fetched.
