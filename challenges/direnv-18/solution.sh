cat > site/.envrc <<'END'
watch_file ~/.config/nix/registry.json
use flake . --override-input toolkit toolkit
END
direnv allow site
