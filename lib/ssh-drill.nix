# Machine config for the ssh drills: sshd on ports 22 and 2222 of this same VM,
# the user ops to log in as, and two small web pages for the tunnel drills, one
# on 127.0.0.1:9000 (the "server side") and one on 127.0.0.1:7000 (the "client
# side"). Root's key and ops's authorized_keys come from each drill's init.
#
#   machine = import ../../lib/ssh-drill.nix;
{ pkgs, ... }:
let
  web = port: dir: {
    wantedBy = [ "multi-user.target" ];
    serviceConfig.ExecStart = "${pkgs.python3}/bin/python3 -m http.server ${toString port} --bind 127.0.0.1 --directory ${dir}";
  };
in
{
  services.openssh = {
    enable = true;
    ports = [ 22 2222 ];
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
    extraConfig = "TrustedUserCAKeys /var/lib/gym/user_ca.pub";
  };
  users.users.ops.isNormalUser = true;
  systemd.tmpfiles.rules = [
    "f /var/lib/gym/user_ca.pub 0644 root root -"
    "f /var/lib/gym/www/index.html 0644 root root - server page"
    "f /var/lib/gym/local/index.html 0644 root root - client page"
  ];
  systemd.services.gym-web-server = web 9000 "/var/lib/gym/www";
  systemd.services.gym-web-client = web 7000 "/var/lib/gym/local";
  environment.systemPackages = [ pkgs.curl ];
}
