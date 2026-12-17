# Machine config for the podman and skopeo drills, which run offline: podman, a
# small image built by Nix (busybox, a /msg file, Cmd /bin/sh) as a docker
# archive in /srv/images/gym-app.tar, loaded for root as gym-app:1 if load is
# true. alice gets subordinate ids for rootless containers. extra is more shell
# run at boot after the load, with podman on its PATH. tool = true also loads
# gym-tool:1, an image whose Entrypoint is a greeting program
# (/bin/greet, Cmd [ "world" ]) and which ships /etc/tool.conf.
#
#   machine = import ../../lib/podman.nix { };
{ load ? true, tool ? false, extra ? "", config ? { } }:
{ pkgs, ... }:
let
  image = pkgs.dockerTools.buildImage {
    name = "gym-app";
    tag = "1";
    copyToRoot = pkgs.buildEnv {
      name = "gym-app-root";
      paths = [ pkgs.busybox ];
      pathsToLink = [ "/bin" ];
    };
    extraCommands = "echo 'hello from the image' > msg";
    config.Cmd = [ "/bin/sh" ];
  };
  toolImage = pkgs.dockerTools.buildImage {
    name = "gym-tool";
    tag = "1";
    copyToRoot = pkgs.buildEnv {
      name = "gym-tool-root";
      paths = [ pkgs.busybox (pkgs.writeScriptBin "greet" "#!/bin/sh\necho \"hello, $*\"\n") ];
      pathsToLink = [ "/bin" ];
    };
    extraCommands = ''
      mkdir -p etc
      printf 'greeting = hello\nlanguage = en\n' > etc/tool.conf
    '';
    config = { Entrypoint = [ "/bin/greet" ]; Cmd = [ "world" ]; };
  };
in {
  imports = [ config ];
  virtualisation.podman.enable = true;
  users.users.alice = { isNormalUser = true; autoSubUidGidRange = true; };
  systemd.services.gym-images = {
    wantedBy = [ "multi-user.target" ];
    before = [ "getty.target" ];
    serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
    path = [ pkgs.podman pkgs.coreutils ];
    script = ''
      mkdir -p /srv/images
      cp ${image} /srv/images/gym-app.tar
      chmod 644 /srv/images/gym-app.tar
    '' + (if load then "podman load -q -i /srv/images/gym-app.tar\n" else "")
      + (if tool then "podman load -q -i ${toolImage}\n" else "") + extra;
  };
}
