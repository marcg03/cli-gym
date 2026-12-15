`scan.sh` should run `./check-host` on each host in `hosts.txt`, but it stops
after the first one. `check-host` must keep the script's own standard input.
Fix the loop by changing only how the host list reaches `read` (keep the
`while read` loop and its body as they are), then save the output of
`./scan.sh` to `report.txt`.
