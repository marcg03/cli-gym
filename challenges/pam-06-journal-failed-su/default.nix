{
  title = "Find a failed su in the journal";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/pam-drill.nix {
    setup = ''
      gym-try-su alice bob bob || true
      gym-try-su carol alice wrong || true
      gym-try-su bob root guess || true
      gym-try-su alice root root || true
    '';
  };
}
