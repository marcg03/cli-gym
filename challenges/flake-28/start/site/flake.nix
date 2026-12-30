{
  outputs = { self }:
    let
      system = "x86_64-linux";
      drv = name: derivation {
        inherit name system;
        builder = "/bin/bash";
        args = [ "-c" "echo ${name} > $out" ];
      };
    in
    {
      legacyPackages.${system} = {
        hello = drv "hello-2.1";
        games = {
          chess = drv "chess-1.4";
          go = drv "go-0.9";
        };
      };
    };
}
