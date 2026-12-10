# LVM

## layers
What are LVM's three layers?
---
Physical volumes (PVs: disks or partitions with an LVM label), volume groups
(VGs: the PVs' space pooled together) and logical volumes (LVs: block
devices cut from a VG, used like partitions as `/dev/<vg>/<lv>`).

## extents (medium)
What is an extent?
---
The unit LVM allocates in, 4 MiB by default (`vgcreate -s`). A VG's space is
counted in physical extents (PEs) on its PVs; an LV is a list of logical
extents (LEs), each mapped to one PE. That's why sizes round up to 4 MiB.

## device-mapper (medium)
How does an LV become a block device?
---
LVM loads a device-mapper table into the kernel, mapping the LV's sectors to
ranges of the PVs. The device is `/dev/dm-N`; `/dev/<vg>/<lv>` and
`/dev/mapper/<vg>-<lv>` are links to it. `dmsetup table` shows the mapping.

## linear
What is a linear LV?
---
The default type: its extents are laid out one after the other, filling one
PV and then continuing on the next. No striping, no copies; losing any PV it
uses loses the LV.

## striped (medium)
What is a striped LV?
---
Its data alternates between N PVs in chunks of the stripe size (`lvcreate
-i N -I size`), like RAID 0: faster, but no redundancy.

## raid (medium)
What are LVM's raid types?
---
`raid1` (mirror copies), `raid4`/`raid5`/`raid6` (parity), `raid10`, built
with the kernel's md raid code under device-mapper (`lvcreate --type raid1
-m 1`). Each leg is a hidden `_rimage` LV with a `_rmeta` LV beside it.

## mirror-type (hard)
`--type mirror` versus `--type raid1`?
---
`mirror` is the old device-mapper mirror target with a separate log LV;
`raid1` uses md raid and is the default for `-m` today. Prefer raid1.

## thin (medium)
What are a thin pool and a thin LV?
---
A thin pool is an LV that hands out space on demand. Thin LVs are created
in it with a virtual size (`-V`) that can exceed the pool: blocks are only
allocated when written. Overcommit means the pool can run out of space.

## thin-snapshot (medium)
How do snapshots work on thin LVs?
---
A thin snapshot is just another thin LV sharing the origin's blocks in the
same pool (`lvcreate -s vg/thinlv`, no size). Cheap, many allowed, and
snapshots of snapshots work.

## snapshot (medium)
What is a classic (thick) snapshot?
---
An LV made with `lvcreate -s -L size vg/origin`: a copy-on-write store that
keeps the origin's old blocks as the origin changes. It needs its own size;
when it fills up it becomes invalid and is lost.

## cache (hard)
What is an LVM cache LV?
---
A slow LV (the origin, on HDD) combined with a fast cache pool or cache
volume (on SSD) via dm-cache (`lvconvert --type cache`), or dm-writecache
for writes only (`--type writecache`).

## segtype (medium)
How do you see an LV's type?
---
`lvs -o +segtype` (linear, striped, raid1, thin-pool, thin, cache...);
`-o +devices` shows which PVs and extents it uses.

## thin-full (medium, react)
What happens when a thin pool fills up?
---
Writes to its thin LVs block, then fail (`--errorwhenfull`), and
filesystems on them can be damaged. The pool has two parts that can fill:
data and metadata. Watch both, grow the pool (`lvextend`), or let
`thin_pool_autoextend_threshold` grow it automatically.

## snapshot-full (medium, react)
What happens when a classic snapshot runs out of space?
---
It becomes invalid and is useless from then on: the origin keeps working,
but the snapshot must be removed. Size it for all the changes the origin
will see while you keep it, or grow it in time.

## snapshot-merge (hard)
How do you roll an LV back to a snapshot?
---
`lvconvert --merge vg/snap`: the origin returns to the snapshot's content
and the snapshot goes away. If the origin is in use, the merge waits until
its next activation.

## raid-sync (medium)
Why is a new raid1 LV busy right after creation?
---
Its legs start out different, so LVM copies one onto the other in the
background (initial sync). Until it is in sync, a lost disk can lose data.
`--nosync` skips it for empty volumes.

## raid-repair (hard, react)
A disk under a raid1 LV failed. How does LVM fix it?
---
The LV keeps running on the other leg, marked partial. Add a new PV to the
VG, then `lvconvert --repair vg/lv` rebuilds the missing leg on it. After a
transient error, `lvchange --refresh` retries the old device.

## pvmove (medium)
What does `pvmove` do?
---
Moves the extents off a PV onto other PVs of the same VG while the LVs stay
in use. Then `vgreduce` takes the emptied PV out of the VG: how you replace a
disk without downtime.

## lvconvert (medium)
What is `lvconvert` for?
---
Changing an LV's type in place: linear to raid1 (`-m 1`) and back, adding
a cache, turning an LV into a thin pool, merging a snapshot. Bigger changes
run in the background through a temporary LV.

## activation
What does it mean for an LV to be active?
---
Its device-mapper device exists, so `/dev/vg/lv` is usable. `vgchange -ay`
or `lvchange -ay` activates; `-an` deactivates (only if not in use).
Inactive LVs exist only in the metadata.

## open (medium, react)
`lvremove` or `lvchange -an` says the LV is in use. Why?
---
Its device is open: mounted, used by swap, LUKS or another LV, or held by a
process. `findmnt`, `lsblk` and `fuser -m` show who.

## partial (medium, react)
What is a partial LV?
---
One whose VG is missing a PV it uses. LVM refuses to activate it unless
told to (`--activationmode partial`, or degraded for raid);
`vgreduce --removemissing` drops the missing PV for good.

## allocation (hard)
What are LVM's allocation policies?
---
Where new extents may go: `normal` (default: no two raid/mirror legs on the
same PV), `contiguous` (one unbroken run), `cling` (on PVs the LV already
uses), `anywhere` (anything, even legs on the same PV). LVs inherit the VG's.
