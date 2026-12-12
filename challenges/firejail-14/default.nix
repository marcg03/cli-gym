{
  title = "Run a command inside a running firejail";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ p.firejail ];
  machine = { pkgs, ... }: {
    systemd.services.web = {
      wantedBy = [ "multi-user.target" ];
      path = [ pkgs.firejail pkgs.coreutils ];
      script = "exec firejail --quiet --noprofile --name=web --hostname=webbox sleep infinity";
    };
  };
}
