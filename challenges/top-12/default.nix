{
  title = "Show only one user's processes";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }:
    {
      users.users.alice = { isNormalUser = true; };
      users.users.bob = { isNormalUser = true; };
      systemd.services = builtins.listToAttrs (map (u: {
        name = "chores-${u}";
        value = {
          wantedBy = [ "multi-user.target" ];
          serviceConfig = { User = u; ExecStart = "${pkgs.coreutils}/bin/sleep infinity"; };
        };
      }) [ "alice" "bob" ]);
    };
}
