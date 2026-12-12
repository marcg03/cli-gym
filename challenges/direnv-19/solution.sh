printf 'nix_direnv_manual_reload\nuse flake\n' > site/.envrc
direnv allow site
