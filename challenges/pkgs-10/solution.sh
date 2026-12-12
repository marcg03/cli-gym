cat > answer.nix <<'EOF'
let pkgs = import <nixpkgs> { };
in pkgs.lib.makeScope pkgs.newScope (self: {
  lib2 = self.callPackage ./lib2.nix { };
  app = self.callPackage ./app.nix { };
})
EOF
