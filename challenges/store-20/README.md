# Answer: Fix a fixed-output hash

```
error: hash mismatch in fixed-output derivation '...-src-1.0.tar.drv':
         specified: sha256-AAAA...
            got:    sha256-...
```

Copy the `got:` hash into `outputHash` (in real code, the `hash` of
`fetchurl` or `fetchFromGitHub`), then build again.

- Fetchers are fixed-output derivations: Nix lets them use the network
  because you promise the result's hash. Put `lib.fakeHash` (all A's) when you
  don't know it yet, and copy it from the error.
- Trust the error only for a source you trust: it means "the download is
  not what was promised".

**Remember:** hash mismatch = copy `got:` after checking the source.
