The `nixConfig` of `site/flake.nix` names a binary cache that holds the
flake's `app`, but `nix build ./site#app` ignores it and builds. Get app from
that cache instead.

