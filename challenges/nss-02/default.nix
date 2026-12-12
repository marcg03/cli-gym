{
  title = "Look up a host name";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    networking.hosts."10.4.0.9" = [ "cache.internal" ];
  };
}
