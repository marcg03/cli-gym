{
  title = "Let a script bring its own tools";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ (import ../../lib/nix.nix p) (p.writeTextDir "share/gym/nix-19-shebang" "${p.cowsay} ${p.cowsay.man}\n") ];
  # The script runs through /usr/bin/env and the store's packages, which the
  # self-test's build sandbox has neither of. Played in the gym.
  selfTest = false;
}
