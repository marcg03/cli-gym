nix store add --mode flat --name vendor-sdk-2.1.tar.gz downloads/vsdk-2.1-linux-x64.tar.gz
nix build -f .
