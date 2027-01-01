# D-Bus

## names
In `busctl list`, what is the difference between `:1.6` and
`org.freedesktop.login1`?
---
- `:1.6` is a unique name: the broker gives one to every connection, and never
  reuses it while the bus runs.
- `org.freedesktop.login1` is a well-known name: a program claims it, and
  callers use it without knowing which connection or PID is behind it.

Like an IP address and a DNS name. The broker is a userspace program; the
kernel only provides the Unix sockets it talks over.

## call-parts
Which four parts name a method call on D-Bus?
---
1. Service: who to ask, a name on the bus (`org.freedesktop.login1`).
2. Object: which thing inside it, a path (`/org/freedesktop/login1`).
3. Interface: a group of methods, properties and signals
   (`org.freedesktop.login1.Manager`).
4. Method: the function (`ListSessions`).

`busctl call` takes them in this order. The object path only looks like a
file path: nothing exists there on disk.

## two-buses
What is the difference between the system bus and the user (session) bus?
---
- System bus: one per machine, for what all users share (logins, network,
  disks). Method calls and claiming a name are denied unless a rule allows
  them.
- User bus: one per logged-in user, for their own programs (notifications,
  keyring). By default its programs can call each other freely, so giving a
  sandboxed app this bus can let it out of the sandbox.

Two separate brokers and sockets, so the same name can exist on both:
`org.freedesktop.systemd1` is PID 1 on one and your own `systemd --user` on
the other.

## activation
`busctl list` shows a name as `(activatable)`, with no PID. What happens when
a program sends it a message?
---
The broker has the service started, holds the message, and delivers it once
the service has claimed the name.

A `.service` file in `dbus-1/system-services` (not a systemd unit) says how:
with `SystemdService=` the broker asks systemd to start that unit. Without
systemd, `dbus-daemon` runs the `Exec=` command itself.

## permission (medium)
A normal user asks a system service over D-Bus to reboot. Who decides if they
may?
---
1. The bus rules: may this user send this call at all?
2. The service, which learns from the broker who is calling.
3. polkit, if the service asks it: yes, no, or ask for a password.

All three are userspace. The kernel only vouches for the caller's user on the
socket, which is why the caller can't fake it.
