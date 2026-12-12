cat > default.nix <<'EOF'
let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  pname = "pretty";
  version = "1.0";
  src = ./src;
  nativeBuildInputs = [ pkgs.makeWrapper ];
  installPhase = ''
    install -Dm755 pretty.sh $out/bin/pretty
    wrapProgram $out/bin/pretty --prefix PATH : ${pkgs.lib.makeBinPath [ pkgs.jq ]}
  '';
}
EOF
nix-build >/dev/null 2>&1
