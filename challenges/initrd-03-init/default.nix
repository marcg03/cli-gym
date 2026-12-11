{
  title = "Find what the kernel runs first";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  prereqs = [ "zstd" "cpio" ];
  machine = { pkgs, ... }: { environment.systemPackages = with pkgs; [ cpio zstd ]; };
}
