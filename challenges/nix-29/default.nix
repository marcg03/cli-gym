{
  title = "Run a script the way a clean CI would";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  # Variables from your own shell that build.sh secretly relies on.
  env = { DEPLOY_TOKEN = "dev-7f3a9c"; EDITOR = "vim"; };
  # nix develop -c needs bash, which the self-test's build sandbox has no
  # PATH entry for. Played in the gym.
  selfTest = false;
  tools = p: [ (import ../../lib/nix.nix p) ];
}
