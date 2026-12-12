{
  outputs = { self }: let
    mk = name: derivation { inherit name; system = "x86_64-linux"; builder = "/bin/sh"; args = [ "-c" "echo > $out" ]; };
  in {
    packages.x86_64-linux = {
      api = mk "api";
      worker = mk "worker";
      dashboard = { name = "dashboard"; };
      cli = mk "cli";
    };
  };
}
