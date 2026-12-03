# Answer: Evaluate a flake at a tag

```sh
nix eval --raw "git+file://$PWD/repo?ref=refs/tags/v1#msg" > out.txt
```

- Flake references take query parameters: `ref` (a branch or tag), `rev`
  (a commit hash), `dir` (a flake in a subfolder). The same works remotely:
  `github:owner/repo/v1`, `github:owner/repo?dir=sub`.
- `nix flake metadata <ref>` shows what a reference resolves to.

**Remember:** `git+file:///path?ref=...` / `?rev=...` / `?dir=...`.
