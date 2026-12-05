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
      packages.${system} = {
        fmt = tool "fmt-1.2" { bin = "fmt"; script = "true"; meta.description = "Rewrites source files in the house style"; };
        jsonfix = tool "jsonfix-0.3" { bin = "jsonfix"; script = "true"; meta.description = "Format JSON files"; };
        lint = tool "lint-0.8" { bin = "lint"; script = "true"; meta.description = "Finds common mistakes"; };
        formatdate = tool "formatdate-2.0" { bin = "formatdate"; script = "true"; meta.description = "Prints dates"; };
      };
    };
}
