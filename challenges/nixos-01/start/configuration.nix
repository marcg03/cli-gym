{
  nixpkgs.hostPlatform = "x86_64-linux";
  services.openssh.enable = true;
  services.nginx.enable = true;
  networking.firewall.allowedTCPPorts = [ 80 443 ];
  system.stateVersion = "26.05";
}
