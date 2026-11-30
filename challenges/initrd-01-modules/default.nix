{
  title = "Look inside the initrd";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: { environment.systemPackages = with pkgs; [ cpio zstd ]; };
}
