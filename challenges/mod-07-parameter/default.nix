{
  title = "Set a module parameter";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    # Simulated WiFi radios, two by default.
    boot.kernelModules = [ "mac80211_hwsim" ];
    environment.systemPackages = [ pkgs.iw pkgs.pciutils pkgs.usbutils ];
  };
}
