A flake's `self` has `rev` when the tree is clean and `dirtyRev` when it has
uncommitted changes. Make `revision.nix` return `rev`, else `dirtyRev`, else
`"unknown"`.
