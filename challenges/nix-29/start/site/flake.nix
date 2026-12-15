{
  outputs = { self }:
    let
      system = "x86_64-linux";
      # Small stand-ins for nixpkgs' builders. tool: a package with one
      # script in bin/. shell: a dev shell with the given variables.
      tool = name: { bin, script, meta ? { } }:
        derivation {
          inherit name system;
          builder = "/bin/bash";
          outputs = [ "out" ];
          SCRIPT = script;
          args = [ "-c" ''
            /bin/busybox mkdir -p $out/bin
            printf '#!/bin/sh\n%s\n' "$SCRIPT" > $out/bin/${bin}
            /bin/busybox chmod +x $out/bin/${bin}
          '' ];
        } // { inherit meta; };
      shell = name: vars:
        derivation ({
          inherit name system;
          builder = "/bin/bash";
          outputs = [ "out" ];
          args = [ "-c" "echo > $out" ];
        } // vars);
    in
    {
      devShells.${system} = {
        default = shell "dev" {
          DATABASE_URL = "postgres://localhost:5433/shop_dev";
          # The shell's tools (coreutils and bash, like nixpkgs' mkShell
          # puts on PATH). The gym fills in where they are.
          PATH = "@tools@";
        };
      };
    };
}
