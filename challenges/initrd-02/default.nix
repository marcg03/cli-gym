{
  title = "List the main archive of an initrd";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  tools = p: [ p.cpio p.zstd ];
  prereqs = [ "cpio" "zstd" ];
}
