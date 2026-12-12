{
  title = "Keep a 2FA secret in pass";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  init = ./init.sh;
  tools = p: [ (p.pass.withExtensions (e: [ e.pass-otp ])) p.gnupg ];
}
