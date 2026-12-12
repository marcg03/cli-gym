derivation {
  name = "tool";
  system = builtins.currentSystem;
  builder = "/bin/sh";
  args = [ "-c" "echo tool > $out" ];
}
