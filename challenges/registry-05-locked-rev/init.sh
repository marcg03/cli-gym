sed "s|@HELPERS@|$PWD/helpers|" flake.nix.in > flake.nix && rm flake.nix.in
g() { git -C helpers -c user.name=gym -c user.email=gym@example.org "$@"; }
git -C helpers init -q && g add flake.nix && g commit -qm 'double'
nix flake lock >/dev/null 2>&1
echo '# triple next' >> helpers/flake.nix && g commit -qam 'note'
