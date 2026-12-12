{
  inputs.motd.url = "path:./motd-src";
  outputs = { self, motd }: {
    text = builtins.readFile "${motd}/motd.txt";
  };
}
