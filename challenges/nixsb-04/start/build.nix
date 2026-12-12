builtins.derivation {
  name = "conf";
  system = builtins.currentSystem;
  builder = "/bin/sh";
  # Copies the first line of /srv/gym.conf to the output.
  args = [ "-c" "read -r line < /srv/gym.conf && echo \"$line\" > $out" ];
}
