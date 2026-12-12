#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
python3 - <<'EOF' || exit 1
import tomllib
from packaging.requirements import Requirement
try:
    deps = [Requirement(d) for d in tomllib.load(open("pyproject.toml", "rb"))["project"]["dependencies"]]
except Exception as e:
    print(f"failed: pyproject.toml's dependencies don't parse: {e}"); raise SystemExit(1)
by = {r.name: r for r in deps}
geo, col = by.get("geo"), by.get("colorama")
ok = geo and [v for v in ["1.3", "1.4", "1.9.2", "2.0", "2.1"] if geo.specifier.contains(v)] == ["1.4", "1.9.2"] and not geo.marker
if not ok:
    print("failed: geo is not required at >=1.4 and <2"); raise SystemExit(1)
if not col or not col.marker or col.marker.evaluate({"sys_platform": "linux"}) or not col.marker.evaluate({"sys_platform": "win32"}):
    print("failed: colorama is not required on Windows only"); raise SystemExit(1)
EOF
echo right
