{
  title = "List the second archive of a stream";
  difficulty = "hard";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ p.cpio p.zstd ];
  prereqs = [ "cpio" "zstd" ];
}
