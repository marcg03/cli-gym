rec {
  base = derivation {
    name = "base";
    system = builtins.currentSystem;
    builder = "/bin/sh";
    args = [ "-c" "echo hello > $out" ];
  };
  app = derivation {
    name = "app";
    system = builtins.currentSystem;
    builder = "/bin/sh";
    args = [ "-c" "echo TODO > $out" ];
  };
}
