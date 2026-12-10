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

## col-lsize
In `lvs`, what is `LSize`?
---
The LV's size. For a thin LV, its virtual size, not the space it uses.

## col-pool (medium)
In `lvs`, what is `Pool`?
---
For thin, cache and VDO LVs, the pool LV they live in. Empty for plain LVs.

## col-origin (medium)
In `lvs`, what is `Origin`?
---
For a snapshot, the LV it is a snapshot of. For a cached LV, the original
slow LV. Empty otherwise.

## col-data-meta (medium)
In `lvs`, what are `Data%` and `Meta%`?
---
How full it is. `Data%`: a snapshot's COW space, or a thin or cache pool's
data (or a thin LV's share of its pool). `Meta%`: a thin or cache pool's
metadata. A pool at 100% stops or errors writes: watch both.

## col-move-log (hard)
In `lvs`, what are `Move` and `Log`?
---
`Move`: the source PV while `pvmove` is moving the LV's extents. `Log`: for
a `--type mirror` LV, the LV holding its sync log.

## col-cpy-convert (hard)
In `lvs`, what are `Cpy%Sync` and `Convert`?
---
`Cpy%Sync`: how far a raid, mirror, cache or `pvmove` copy is in sync (100
= done). `Convert`: the temporary LV `lvconvert` uses while converting.

## attr-read (medium)
How do you read an `lv_attr` such as `-wi-a-----`?
---
Ten positions, one letter each, `-` for none: 1 type, 2 permissions,
3 allocation policy, 4 fixed minor, 5 state, 6 open, 7 target type, 8 zero,
9 health, 10 skip activation. `-wi-a-----` = plain LV, writable, inherited
allocation, active, not open.

## attr-type (medium)
`lv_attr` position 1, the volume type: what do `-`, `r`, `t`, `V`, `s`, `o`,
`C` mean?
---
`-` plain (linear or striped), `r` raid (`R` not yet synced), `m` mirror,
`t` thin pool, `V` thin volume, `s` snapshot, `o` origin of a snapshot,
`C` cached. Hidden parts: `i` raid/mirror image, `e` metadata, `T` pool data.

## attr-perm-alloc (hard)
`lv_attr` positions 2 and 3?
---
2, permissions: `w` writable, `r` read-only. 3, allocation policy: `i`
inherited (from the VG, normally), `n` normal, `c` contiguous, `l` cling, `a`
anywhere; capital while locked (during `pvmove`).

## attr-state (medium)
`lv_attr` positions 5 and 6?
---
5, state: `a` active (has a device-mapper device), `-` inactive, `s`
suspended, `I` invalid snapshot. 6: `o` open, the device is in use (mounted,
or held by a process).

## attr-target-zero (hard)
`lv_attr` positions 4, 7 and 8?
---
4: `m` fixed minor number. 7, kernel target type: `r` raid, `t` thin, `s`
snapshot, `m` mirror, `C` cache, `-` plain linear/striped. 8: `z` new blocks
are zeroed before use (thin pools).

## attr-health (medium, react)
`lv_attr` position 9 shows `p`, `r` or `D`. What's wrong?
---
`p` partial: a PV it uses is missing. `r` (raid) refresh or repair needed
after write errors. `D` (thin pool) out of data space; `F` failed, `M`
metadata read-only.

## attr-skip (hard)
`lv_attr` position 10 shows `k`. What does it mean?
---
Skip activation: the LV isn't activated with its VG (thin snapshots have it
by default); `lvchange -ay -K` activates it anyway.
