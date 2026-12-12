cat > textstats.nix <<'EOF'
{ buildPythonPackage, setuptools }:
buildPythonPackage {
  pname = "textstats";
  version = "1.0";
  src = ./textstats;
  pyproject = true;
  build-system = [ setuptools ];
}
EOF
nix-build >/dev/null 2>&1
