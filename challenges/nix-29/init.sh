t=$(dirname "$(command -v mktemp)"):$(dirname "$(command -v bash)")
sed -i "s|@tools@|$t|" site/flake.nix
chmod +x site/build.sh
