{
  title = "Set a module parameter for good";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    boot.kernelModules = [ "mac80211_hwsim" ];  # two simulated WiFi radios
    environment.systemPackages = [ pkgs.iw ];
  };
}
