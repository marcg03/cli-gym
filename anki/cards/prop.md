# Mount propagation

## types
What are the four mount propagation types?
---
`shared`: mount events spread to and from its peers. `slave`: receives events
from its master but sends none. `private`: neither. `unbindable`: private and
can't be bind-mounted.

## why
Why does mount propagation exist?
---
So a mount (a USB stick, a network share) shows up in other mount namespaces
and bind mounts too: copies of a mount stay linked in a peer group, unless made
private.

## systemd-default (medium)
What propagation does `/` have on a systemd machine, and why does it matter?
---
`shared`, set by systemd at boot. A new mount namespace then starts in the same
peer groups, so its mounts leak back unless it makes them private
(`unshare -m` does, by default).

## mountinfo (medium)
Where do you see a mount's propagation in `/proc/self/mountinfo`?
---
In the optional fields before ` - `: `shared:N` (peer group N), `master:N`
(slave of group N), `propagate_from:N`, `unbindable`. No field means private.

## rbind (medium)
`mount --bind` versus `mount --rbind`?
---
`--bind` copies one mount; `--rbind` also the mounts below it. Combined with
`--make-rslave`, a recursive bind gives a container the host's tree without
sending mounts back.
