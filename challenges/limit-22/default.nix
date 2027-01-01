{
  title = "Fix a tmux session that is only limited on some days";
  difficulty = "hard";
  kind = "react";
  prereqs = [ "tmux" ];
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ p.tmux ];
  machine = import ../../lib/limit-drill.nix {
    # Your other tmux session, opened when you log in.
    config.programs.bash.loginShellInit = ''
      tmux has-session -t =mail 2> /dev/null || (cd && tmux new-session -d -s mail)
    '';
  };
}
