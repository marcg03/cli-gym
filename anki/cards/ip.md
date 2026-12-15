# ip (iproute2)

## objects
What does `ip OBJECT COMMAND` work on?
---
`link` (interfaces), `addr` (addresses), `route` (routing tables), `rule`
(policy routing), `neigh` (ARP/NDP cache), `netns` (network namespaces),
`monitor` (watch changes), `maddr`, `tunnel`. Objects and commands abbreviate:
`ip a`, `ip r`, `ip l`, `ip n`, `ip a s dev lo`.

## kernel-side
Where does the state that `ip` shows live?
---
In the kernel: interfaces, addresses, routes and neighbors are kernel
objects, and ip talks to it over netlink (rtnetlink). Changes take effect at
once and vanish on reboot; persistent setup belongs to networkd,
NetworkManager or the NixOS `networking.*` options.

## output-modes
Which options change how ip prints?
---
- `-br` (`-brief`): one line per interface.
- `-o` (`-oneline`): each record on one line, for grep and awk.
- `-j` (`-json`), `-p` (`-pretty`) with it: JSON, for jq.
- `-c` color, `-s` statistics (twice for more), `-d` details (link type,
  bridge/vlan settings), `-4`/`-6` one family, `-n NS` run in a namespace.

## old-tools
Which old net-tools commands do ip and ss replace?
---
`ifconfig` -> `ip addr`, `ip link`; `route` -> `ip route`; `arp` -> `ip
neigh`; `netstat -tulpn` -> `ss -tulpn`; `netstat -i` -> `ip -s link`;
`iptunnel` -> `ip tunnel`. net-tools is unmaintained and doesn't show
everything (secondary addresses without labels, policy routing).

## link
Which `ip link` commands do you use most?
---
`ip link set eth0 up|down`, `ip link set eth0 mtu 9000`, `ip link set eth0
name lan0` (when down), `ip link set eth0 address 02:...`, `ip link set eth0
master br0` / `nomaster`, `ip link add NAME type veth|bridge|vlan|dummy|wireguard
...`, `ip link del NAME`.

## link-state (medium)
In `ip link`, what do `UP`, `LOWER_UP`, `NO-CARRIER` and `state DOWN` mean?
---
`UP` in the flags: you (admin) set it up. `LOWER_UP`: the physical layer
has a carrier (cable, link). `NO-CARRIER`: up, but no cable or peer. `state
UP/DOWN/UNKNOWN` is the operational state (`UNKNOWN` is normal for lo and
some virtual links).

## addr
How do you add and remove addresses with ip?
---
`ip addr add 10.0.0.5/24 dev eth0` (prefix length matters: it also adds the
subnet route), `ip addr del 10.0.0.5/24 dev eth0`, `ip addr flush dev eth0`
(all of them: careful over ssh). `label eth0:1` for old-style aliases,
`brd +` sets the broadcast address.

## addr-fields (medium)
What do `scope`, `secondary`, `dynamic` and `valid_lft` mean in `ip addr`?
---
- `scope host` (only this machine, lo), `link` (this link, fe80::),
  `global` (routable).
- `secondary`: another address in a subnet that already has a primary;
  deleting the primary removes secondaries unless `promote_secondaries`.
- `dynamic` with `valid_lft`/`preferred_lft`: leased (DHCP, SLAAC) and
  expiring; static ones say `forever`.

## route-read
How do you read a line of `ip route`?
---
`default via 192.168.1.1 dev wlan0 proto dhcp src 192.168.1.20 metric 600`:
destination (`default` = 0.0.0.0/0), gateway (`via`), interface, who added
it (`proto kernel|dhcp|static|boot`), preferred source address, metric
(lower wins among equal prefixes). `scope link` routes have no gateway.

## route-pick (react)
How does the kernel choose among routes?
---
Longest matching prefix first (a /16 beats a /12 beats default), then the
lowest metric, after policy rules pick the table. Don't guess from the
listing: `ip route get ADDR` runs the real lookup and prints the route,
interface and source address.

## route-edit
Which `ip route` commands change routes?
---
`add` (fails with "File exists" if the key exists), `del`, `replace` (add or
overwrite, atomic), `change` (modify only), `flush`. A route's key is
prefix, table, metric and TOS. `ip route add default via 10.0.0.1`,
`ip route add 10.8.0.0/16 dev wg0`, `ip route add blackhole 10.9.0.0/16`.

## tables-rules (hard)
What are routing tables and `ip rule`?
---
The kernel has several tables: `local` (255, own addresses), `main` (254,
what `ip route` shows), `default` (253), plus numbered ones. `ip rule`
lists rules in priority order (`from`, `to`, `iif`, `fwmark` selectors) that
pick the table to consult. `ip route show table all` shows all tables.

## neigh
What does `ip neigh` show?
---
The neighbor cache: IP to MAC for hosts on the same link (ARP for IPv4, NDP
for IPv6) with a state: `REACHABLE`, `STALE` (old but usable), `DELAY`,
`FAILED` (no answer: wrong VLAN, host down, cable). `ip neigh flush dev
eth0` clears it.

## netns (medium)
How do you work with network namespaces using ip?
---
`ip netns add red` (a file in `/run/netns`), `ip netns exec red CMD`, `ip
netns list`, `ip link set veth1 netns red`, `ip -n red addr`. Each
namespace has its own interfaces, routes, firewall and sockets (a kernel
feature; containers use it).

## monitor (medium)
How do you watch network changes as they happen?
---
`ip monitor` (or `ip monitor link address route neigh`): prints each change
the kernel announces over netlink: links going up and down, addresses
added, routes changing. `ip -t monitor` adds timestamps.

## stats
How do you see interface error and drop counters?
---
`ip -s link show eth0` (`-s -s` for detailed errors): RX/TX bytes, packets,
errors, dropped, overruns, carrier errors. Rising errors point to cabling or
driver problems; drops to full queues or filters.
