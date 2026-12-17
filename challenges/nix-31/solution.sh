sed -i 's|    builder = "/bin/busybox";|&\n    __contentAddressed = true;\n    outputHashMode = "recursive";\n    outputHashAlgo = "sha256";|' default.nix
nix build --extra-experimental-features ca-derivations -f . v1 v2 --no-link --print-out-paths
