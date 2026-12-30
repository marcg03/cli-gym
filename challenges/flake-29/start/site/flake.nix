let
  version = "3.2";
in
{
  description = "Tools for the site";

  outputs = { self }: {
    inherit version;
    packages.x86_64-linux.hello = derivation {
      name = "hello-${version}";
      system = "x86_64-linux";
      builder = "/bin/bash";
      args = [ "-c" "echo hello > $out" ];
    };
  };
}
