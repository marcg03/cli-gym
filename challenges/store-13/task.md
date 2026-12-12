Garbage collection keeps the dev shells `shell-api` and `shell-site` from
`pkgs.nix` in the store, but their projects in `old/` are abandoned. Free them;
the shell of `proj` must stay.
