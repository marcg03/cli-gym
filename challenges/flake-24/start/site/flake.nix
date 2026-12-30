{
  outputs = { self }:
    let
      system = "x86_64-linux";
      version = "3.2";
      drv = name: derivation {
        inherit name system;
        builder = "/bin/bash";
        args = [ "-c" "echo ${name} > $out" ];
      };
      count = builtins.length (builtins.attrNames self.packages.${system});
    in
    {
      packages.${system} = {
        motd = drv "motd-${version}";
        banner = drv "banner-${version}";
      };
      motd = "Release ${version}, ${toString count} packages";
    };
}
