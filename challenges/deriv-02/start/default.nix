derivation {
  name = "note";
  system = builtins.currentSystem;
  builder = "/bin/sh";
  args = [ "-c" "echo \"$message\" > $out" ];
}
