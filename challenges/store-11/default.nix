{
  title = "Deduplicate the store";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  # Optimise hard-links files, which it can't do across the gym's read-only
  # paths in a store of its own, so this drill keeps its store under
  # /tmp/nix-root, and builds nothing (Nix can't build there in the gym).
  tools = p: [ ((import ../../lib/nix.nix p) // { gymNixStore = false; }) ];
}
