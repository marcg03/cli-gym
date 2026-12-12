{
  title = "Find where a login became the user";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.users.alice.isNormalUser = true;
    systemd.services.alice-job = {
      wantedBy = [ "multi-user.target" ];
      path = with pkgs; [ coreutils shadow.su ];
      script = "exec su - alice -c 'exec sleep infinity'";
    };
  };
}
