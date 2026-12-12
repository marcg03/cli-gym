# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
mkwheel() { python3 - "$@" <<'EOF'
import base64, hashlib, os, sys, zipfile
name, ver, *reqs = sys.argv[1:]
os.makedirs("wheels", exist_ok=True)
di = f"{name}-{ver}.dist-info"
files = {
    f"{name}/__init__.py": f'__version__ = "{ver}"\n\ndef hello():\n    return "Hello from {name} {ver}!"\n',
    f"{di}/METADATA": f"Metadata-Version: 2.1\nName: {name}\nVersion: {ver}\n"
        + "".join(f"Requires-Dist: {r}\n" for r in reqs),
    f"{di}/WHEEL": "Wheel-Version: 1.0\nGenerator: gym\nRoot-Is-Purelib: true\nTag: py3-none-any\n",
}
rec = []
with zipfile.ZipFile(f"wheels/{name}-{ver}-py3-none-any.whl", "w") as z:
    for p, c in files.items():
        z.writestr(p, c)
        h = base64.urlsafe_b64encode(hashlib.sha256(c.encode()).digest()).rstrip(b"=").decode()
        rec.append(f"{p},sha256={h},{len(c)}")
    rec.append(f"{di}/RECORD,,")
    z.writestr(f"{di}/RECORD", "\n".join(rec) + "\n")
EOF
}
mkwheel geo 1.0; mkwheel geo 1.5; mkwheel geo 2.0
mkdir -p "$HOME/.config/uv"
printf 'no-index = true\nfind-links = ["%s/wheels"]\n' "$PWD" > "$HOME/.config/uv/uv.toml"
uv init -q --vcs none --app --name app app
rm -f app/main.py
(cd app && uv add -q 'geo<2' && sed -i 's/"geo<2"/"geo>=2"/' pyproject.toml)
