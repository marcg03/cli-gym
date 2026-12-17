# Two versions of the same build script: v2 only reworded a comment, and
# the result is byte for byte the same.
let
  greeting = version: comment: derivation {
    name = "greeting";
    system = builtins.currentSystem;
    builder = "/bin/busybox";
    args = [ "sh" "-c" ''
      # ${comment}
      echo hello > $out
    '' ];
  };
in {
  v1 = greeting "v1" "Write the greeting.";
  v2 = greeting "v2" "Write the greeting file.";
}
