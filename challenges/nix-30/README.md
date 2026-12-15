# Answer: Record an input update as its own commit

```sh
nix flake update helpers --commit-lock-file
```

- The commit's subject is `flake.lock: Update`, and the body lists each `Updated input`, `Added input` or `Removed input` with old and new locked URL. Only `flake.lock` is committed, even if other files are staged or changed.
- It works on any command that writes the lock: `nix flake update`, `nix flake lock`, and `nix build`/`nix run` when they lock a new input. The setting `commit-lock-file-summary` replaces the subject line.
- The flake must be in a git repository and git needs your name and email.
- Related lock flags: `--no-write-lock-file` (use a changed lock in memory but don't write it, e.g. in a read-only checkout), `--no-update-lock-file` (fail if the lock would change, for CI), `--override-input NAME URL` (one run with another input).
- Userspace: Nix runs git.

**Remember:** `--commit-lock-file` makes Nix commit `flake.lock` itself, with a message listing every input it updated.
