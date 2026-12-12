`/root/as-alice CMD` runs a command as `alice`, yet `/root/as-alice cat
/srv/root-only.txt` works, though only the group `root` may read that file. Fix
the script so the command runs with alice's own gid and groups.
