# Same value as nix develop -c (which the self-test sandbox cannot run: no bash on PATH there).
(eval "$(nix print-dev-env ./site 2>/dev/null)"; echo "$DATABASE_URL") | tail -n 1 > out.txt
