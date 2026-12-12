{
  title = "Run a command in a NixOS container";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  mem = 1536;
  machine = { pkgs, ... }: {
    containers.web = {
      autoStart = true;
      config = { pkgs, ... }: {
        system.stateVersion = "25.11";
        nix.enable = false;
        environment.etc."gym-token".text = "tok-7f3a91c2";
      };
    };
    containers.db = {
      autoStart = false;
      config = { pkgs, ... }: { system.stateVersion = "25.11"; nix.enable = false; };
    };
  };
}
