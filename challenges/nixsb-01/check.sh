#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f probe.nix ] || fail "there is no probe.nix"
grep -q derivation probe.nix || fail "probe.nix is not a derivation"
cat > /tmp/gym-probe.nix <<'END'
builtins.derivation { name = "gym-probe"; system = builtins.currentSystem; builder = "/bin/sh";
  args = [ "-c" "for f in /*; do echo $f; done > $out" ]; }
END
want=$(cat "$(nix build -f /tmp/gym-probe.nix --no-link --print-out-paths)")
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt is not the sandbox's / (expected: $(echo $want))"
echo right
