{
  title = "Read the firewall rules";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    networking.firewall.enable = false;
    environment.systemPackages = [ pkgs.nftables ];
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ kmod e2fsprogs lvm2 cryptsetup mdadm util-linux coreutils systemd iproute2 nftables procps ];
      serviceConfig.Type = "oneshot";
      script = ''
        nft -f - <<'NFT'
        table inet guard {
          chain input {
            type filter hook input priority 0; policy accept;
            tcp dport 2375 drop
          }
        }
        NFT
      '';
    };
  };
}
