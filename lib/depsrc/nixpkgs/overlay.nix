final: prev:
let
  # There is no network in the gym, so these two take what the real fetchers
  # would download from ./upstream. Like the real ones, fetchFromGitHub gives an
  # unpacked folder and fetchurl gives the file as it is, here a .tar.gz.
  fetchFromGitHub = { owner, repo, tag }:
    final.runCommandLocal "source" { } "cp -r ${./upstream}/${repo}-${tag} $out";
  fetchurl = { url }:
    let name = final.lib.removeSuffix ".tar.gz" (baseNameOf url);
    in final.runCommandLocal "${name}.tar.gz" { } ''
      cp -r ${./upstream}/${name} . && chmod -R u+w ${name}
      tar --sort=name --mtime=@1 --owner=0 --group=0 -czf $out ${name}
    '';
in
{
  tinyfx = final.callPackage ./pkgs/by-name/ti/tinyfx/package.nix { inherit fetchFromGitHub; };
  chime = final.callPackage ./pkgs/by-name/ch/chime/package.nix { inherit fetchurl; };
}
