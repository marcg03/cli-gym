{
  title = "Reload when an imported file changes";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ (import ../../lib/direnv.nix p) (import ../../lib/nix.nix p) ];
  # nix-direnv's cache is a link into /nix/store, which the self-test's store
  # (under $TMPDIR) never fills, so it rebuilds every time there. Played in the gym.
  selfTest = false;
}
