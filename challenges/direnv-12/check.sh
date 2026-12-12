#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
# What CMD prints inside DIR, as direnv loads it (direnv's own lines dropped).
load() {
  local got
  if ! got=$(direnv exec "$1" sh -c "$2" 2>&1); then
    echo "failed: direnv won't load $1/.envrc:"; echo "$got" | sed 's/^/  /'; exit 1
  fi
  echo "$got" | grep -v -e '^direnv:' -e '^nix-direnv:' | tail -n 1
}
[ -z "$(ls -A ~/.local/share/direnv/allow 2>/dev/null)" ] || fail "something was allowed with direnv allow; restart and use the config instead"
for p in api web; do
  got=$(load work/$p 'echo "$SERVICE"')
  [ "$got" = $p ] || fail "work/$p/.envrc doesn't load"
done
mkdir -p work/.gym-new; trap 'rm -rf work/.gym-new' EXIT
echo 'export SERVICE=new' > work/.gym-new/.envrc
got=$(load work/.gym-new 'echo "$SERVICE"')
[ "$got" = new ] || fail "a new .envrc under ~/work isn't trusted"
echo right
