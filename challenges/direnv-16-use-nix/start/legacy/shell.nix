# A small stand-in for pkgs.mkShell: a dev shell with the given variables.
let
  shell = name: vars: derivation ({
    inherit name;
    system = "x86_64-linux";
    builder = "/bin/bash";
    outputs = [ "out" ];
    args = [ "-c" "echo > $out" ];
  } // vars);
in
shell "legacy" {
  PGDATA = "/var/lib/postgresql/16";
  shellHook = "echo 'legacy shell'";
}
