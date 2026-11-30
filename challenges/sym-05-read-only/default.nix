{
  title = "Write to a read-only filesystem";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = {
    fileSystems."/data" = { device = "tmpfs"; fsType = "tmpfs"; options = [ "ro" ]; };
  };
}
