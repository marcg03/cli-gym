{
  title = "A build tool: nativeBuildInputs";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  tools = p: [ ((import ../../lib/nix.nix p).withStore [ p.stdenv p.zlib p.zlib.dev p.pkg-config ]) ];
}
