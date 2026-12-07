{
  title = "Bring a script's tools with nix-shell";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ (import ../../lib/nix.nix p) (p.writeTextDir "share/gym/nix-20-nix-shell-shebang" "${toString p.jq.all} ${p.stdenv}\n") ];
  # The script runs through /usr/bin/env and the store's packages, which the
  # self-test's build sandbox has neither of. Played in the gym.
  selfTest = false;
}
