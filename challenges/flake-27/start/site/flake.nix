{
  outputs = { self }:
    let
      hashes = builtins.fromJSON (builtins.readFile ./hashes.json);
      names = [ "backup" "fmt" "hello" "lint" "scan" "serve" "watch" ];
      forSystem = system: map
        (name: {
          inherit name;
          value = derivation {
            inherit name system;
            hash = hashes.${name}.${system};
            builder = "/bin/bash";
            args = [ "-c" "echo $hash > $out" ];
          };
        })
        names;
    in
    {
      packages = {
        x86_64-linux = builtins.listToAttrs (forSystem "x86_64-linux");
        aarch64-linux = builtins.listToAttrs (forSystem "aarch64-linux");
      };
    };
}
