`data.nix` holds `base` and `extra`, both with a nested `db` set. Write `answer.nix`
that merges `extra` into `base` so the keys inside `db` from both survive. You can
use `(import <nixpkgs> {}).lib` or `import <nixpkgs/lib>`.
