The dev shell of `site` takes its variables from `site/env.nix`. Editing
`env.nix` doesn't change the shell direnv loads until you touch
`flake.nix`. Fix `site/.envrc` so an edit to `env.nix` reloads it too.
Allow it.
