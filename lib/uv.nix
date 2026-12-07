# uv for drills: no network, so never download a Python; use the one from Nix
# (as on NixOS). only-system also skips uv's libc probe of /bin/sh, which fails
# in the self-test build sandbox. The sandbox has no /etc/ssl, and uv refuses to
# start its HTTP client without CA certificates.
pkgs:
pkgs.symlinkJoin {
  name = "uv-${pkgs.uv.version}";
  paths = [ pkgs.uv ];
  nativeBuildInputs = [ pkgs.makeWrapper ];
  postBuild = ''
    for b in uv uvx; do
      wrapProgram $out/bin/$b --set-default UV_PYTHON_DOWNLOADS never \
        --set-default UV_PYTHON_PREFERENCE only-system \
        --set-default SSL_CERT_FILE ${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt
    done
  '';
}
