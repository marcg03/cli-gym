{
  outputs = { self }:
    let
      system = "x86_64-linux";
    in
    {
      packages.hello = derivation {
        name = "hello-2.1";
        inherit system;
        builder = "/bin/bash";
        args = [ "-c" "echo hello > $out" ];
      };
    };
}
