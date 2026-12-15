# The vendor's licence forbids automatic downloads, so the SDK is a
# fixed-output path you have to put into the store by hand.
derivation {
  name = "vendor-sdk-2.1.tar.gz";
  system = builtins.currentSystem;
  builder = "/bin/busybox";
  outputHashMode = "flat";
  outputHashAlgo = "sha256";
  outputHash = "6d7f3dfe390853869d42572184283c67cbac3c12ca2e93771befd1d7e97bb7f4";
  args = [ "sh" "-c" ''
    cat >&2 <<EOF
    ***
    Unfortunately, we cannot download file vendor-sdk-2.1.tar.gz automatically.
    Please download it from https://vendor.example/sdk and add it to the Nix
    store using either
      nix-store --add-fixed sha256 vendor-sdk-2.1.tar.gz
    or
      nix-prefetch-url --type sha256 file:///path/to/vendor-sdk-2.1.tar.gz
    ***
    EOF
    exit 1
  '' ];
}
