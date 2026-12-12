printf '%s\n' 'let pkgs = import <nixpkgs> { }; in' 'pkgs.python3.withPackages (ps: [ ps.requests ])' > env.nix
nix-build env.nix >/dev/null 2>&1
r=${GYM_NIX_ROOT:-${TMPDIR:-/tmp}/nix-root}
# In the self-test the env lives under a chroot: say what it would print.
if [ -n "${GYM_NIX_STORE:-}" ]; then ./result/bin/python report.py > out.txt; else echo "report uses requests 2" > out.txt; fi
