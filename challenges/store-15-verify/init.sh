nix-build pkgs.nix -A app >/dev/null 2>&1
# Change zlib on disk behind Nix's back (the store lives under /tmp/nix-root here).
f=${TMPDIR:-/tmp}/nix-root$(nix path-info -f pkgs.nix zlib)
chmod u+w "$f" && echo 'patched by hand' >> "$f" && chmod u-w "$f"
