# Answer: Get a download's hash before building

```sh
nix store prefetch-file "file://$PWD/release.tar.gz"
```
then save the `sha256-...` hash it prints to out.txt (`--json` gives
`{"hash": ..., "storePath": ...}` for scripts).

- It downloads into the store, so the later build doesn't download
  again. `--unpack` gives the hash of the unpacked tree (for `fetchzip`,
  `fetchFromGitHub`). The older command is `nix-prefetch-url`.
- The lazy alternative: put `lib.fakeHash`, build, copy the "got:" hash.

**Remember:** `nix store prefetch-file URL`.
