# Machine config for the PAM drills, which run in the VM:
#
# - users alice (in wheel), bob and carol, each with their own name as password,
#   and root with the password root
# - pamtester, faillock, and gym-try-su, which the checks use to run su as a
#   normal user on a terminal (see pam-try-su.py)
# - setup: a script run once at boot, before you log in, to build the drill's
#   starting state. In it, `stack NAME` writes its standard input to
#   /etc/pam.d/NAME as a plain file, in place of NixOS's link to the store.
#
#   machine = import ../../lib/pam-drill.nix { setup = '' ... ''; };
#   machine = { imports = [ (import ../../lib/pam-drill.nix { }) ]; ... };
{ setup ? "" }:
{ lib, pkgs, ... }:
let
  try-su = pkgs.writeShellScriptBin "gym-try-su"
    ''exec ${pkgs.python3}/bin/python3 ${./pam-try-su.py} "$@"'';
in
{
  users.users.root.password = "root";
  # The self-test VM gives root an empty password file, which would win.
  users.users.root.hashedPasswordFile = lib.mkForce null;
  users.users.alice = { isNormalUser = true; extraGroups = [ "wheel" ]; password = "alice"; };
  users.users.bob = { isNormalUser = true; password = "bob"; };
  users.users.carol = { isNormalUser = true; password = "carol"; };
  environment.systemPackages = [ pkgs.pamtester pkgs.linux-pam try-su ];

  systemd.services.gym-world = {
    wantedBy = [ "multi-user.target" ];
    after = [ "gym-setup.service" ];
    before = [ "getty.target" ];
    path = with pkgs; [ coreutils gnused gnugrep shadow util-linux systemd linux-pam pamtester try-su ];
    serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
    script = ''
      stack() { rm -f "/etc/pam.d/$1"; cat > "/etc/pam.d/$1"; }
      ${setup}
    '';
  };
}
