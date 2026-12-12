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
        hello = tool "hello-1.0" { bin = "hello"; script = ''echo "hello, $1"''; };
        greet = tool "greet-2.1" { bin = "greet"; script = ''echo "Good morning, $1!"''; };
      };
      apps.${system} = {
        greet = {
          type = "app";
          program = "${self.packages.${system}.greet}/bin/greet";
        };
      };
    };
}
