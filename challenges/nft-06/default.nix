{
  title = "Create an nftables chain";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    networking.firewall.enable = false;
    environment.systemPackages = with pkgs; [ nftables conntrack-tools ];
  };
}
