# Machine config for the cgroup drills done by hand, without systemd: runs script
# in /sys/fs/cgroup at boot, before you get a shell, to make groups and start
# processes. What it starts keeps running.
#
#   machine = import ../../lib/cgroup-drill.nix ''
#     mkdir lab
#     sleep infinity &
#     echo $! > lab/cgroup.procs
#   '';
script:
{ ... }: {
  systemd.services.gym-world = {
    wantedBy = [ "multi-user.target" ];
    after = [ "gym-setup.service" ];
    before = [ "getty.target" ];
    serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
    script = "cd /sys/fs/cgroup\n" + script;
  };
}
