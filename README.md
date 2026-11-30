# cli-gym

A LeetCode for the Linux command line. Each challenge is a small world with
something to fix or find. You solve it with ordinary tools, and `gym check` tells
you whether you got it.

Challenges about files (the drills, sed-fix-config) run in a bubblewrap sandbox
that starts instantly. Challenges about a running system (services, disks, DNS)
boot a small NixOS microVM.

## Requirements

- Linux with Nix and flakes enabled.
- For the sandbox: unprivileged user namespaces, which NixOS allows by default.
  This should print `0`:
  `nix shell nixpkgs#bubblewrap -c bwrap --unshare-user --uid 0 --ro-bind / / id -u`
- For the VM: KVM (`ls -l /dev/kvm`). Without it the VM runs emulated and is very slow.

## Play

```sh
nix run .#sed-fix-config
```

Challenges:

```
sed-fix-config           easy    edit a config file with one sed command
deleted-file-disk-full   medium  rescue a deleted, still open log and free its disk
out-of-inodes            medium  No space left on device, but df -h shows room
dns-broken               medium  dig resolves a name, ping does not
borked-nginx             medium  nginx won't serve: config test, error log, unit limits
```

Drills teach one technique each and build on each other, like flash cards. Do them
in order:

```
shell-01-save-output           save a command's output to a file
grep-01-search                 find lines that contain a word
grep-02-ignore-case            match regardless of case
grep-03-invert                 keep the lines that don't match
grep-04-count                  count matching lines
grep-05-line-numbers           show where the matches are
grep-06-whole-word             match whole words only
grep-07-line-start             match at the start of a line
grep-08-line-end               match at the end of a line
grep-09-empty-lines            remove empty lines
grep-10-character-class        match any one of several characters
grep-11-only-matching          print only the part that matches
grep-12-extended-plus          one or more: extended patterns
grep-13-alternation            match one pattern or another
grep-14-fixed-strings          search for text that looks like a pattern
grep-15-several-files          search several files at once
grep-16-no-filename            hide the file names
grep-17-recursive              search a whole folder tree
grep-18-list-files             list which files match
grep-19-include                search only some kinds of files
grep-20-after-context          show the lines after a match
grep-21-context                show the lines around a match
sed-01-substitute              replace text in every line
sed-02-global                  replace every match, not just the first
sed-03-delimiter               replace paths: use another delimiter
sed-04-ampersand               reuse the match in the replacement
sed-05-capture-groups          swap parts of a line
sed-06-nth-match               replace only the nth match
sed-07-ignore-case             replace regardless of case
sed-08-delete-lines            delete matching lines
sed-09-line-number             delete a line by its number
sed-10-print-only              print only some lines
sed-11-line-range              print a range of lines
sed-12-pattern-range           print the lines between two patterns
sed-13-address-and-substitute  replace only on some lines
sed-14-insert                  insert a line before another
sed-15-append                  add a line after another
sed-16-change                  replace whole lines
sed-17-several-commands        run several commands at once
sed-18-in-place                edit the file itself
sed-19-backup                  edit in place and keep a backup
awk-01-first-field             print the first field
awk-02-any-field               print any field
awk-03-several-fields          print several fields, in any order
awk-04-last-field              print the last field
awk-05-field-count             count the fields on each line
awk-06-separator               split on another character
awk-07-separator-pattern       split on more than one character
awk-08-output-separator        choose what goes between output fields
awk-09-pattern                 select lines with a pattern
awk-10-pattern-action          act only on matching lines
awk-11-number-condition        compare a field with a number
awk-12-string-equals           match a field exactly
awk-13-field-pattern           match a pattern in one field
awk-14-and-or                  combine conditions
awk-15-skip-header             skip the header line
awk-16-sum                     add up a column
awk-17-average                 average a column
awk-18-begin                   print something before the first line
awk-19-maximum                 find the largest value
awk-20-count-by-key            count lines per value
awk-21-sum-by-key              add up per value
awk-22-printf                  format the output
awk-23-length                  use the length of a line
awk-24-toupper                 change the case of a field
awk-25-gsub                    replace text inside awk
head-01-first-lines            keep the first lines
head-02-all-but-last           drop the last lines
tail-01-last-lines             keep the last lines
tail-02-from-line              start from a given line
wc-01-lines                    count lines
wc-02-words                    count words
wc-03-just-the-number          get only the number
cut-01-characters              cut out characters
cut-02-field                   cut out a field
cut-03-several-fields          cut out several fields
cut-04-field-range             cut from a field to the end
tr-01-translate                change characters into others
tr-02-delete                   delete characters
tr-03-squeeze                  squeeze repeated characters
tr-04-one-word-per-line        put each word on its own line
sort-01-alphabetical           sort lines
sort-02-reverse                sort backwards
sort-03-numeric                sort numbers by value
sort-04-by-field               sort by one column
sort-05-separator              sort a CSV by a column
sort-06-unique                 sort and drop duplicates
sort-07-human-sizes            sort sizes like 2K and 1G
sort-08-ignore-case            sort ignoring case
uniq-01-collapse               collapse repeated lines
uniq-02-count                  count repeated lines
uniq-03-only-repeated          keep only the repeated lines
uniq-04-only-unique            keep only the lines that appear once
uniq-05-sort-first             sort first, with a pipe
find-01-everything             list everything in a tree
find-02-by-name                find files by name
find-03-type                   find only folders
find-04-iname                  find a name in any case
find-05-maxdepth               stay near the top
find-06-size                   find big files
find-07-empty                  find empty files
find-08-not                    find what doesn't match
find-09-or                     find one name or another
find-10-path                   find by a folder in the path
find-11-delete                 delete what you find
find-12-exec                   run a command on each file
find-13-printf                 print your own format
xargs-01-arguments             turn lines into arguments
xargs-02-n                     pass a few arguments at a time
xargs-03-replace               put each line inside a command
xargs-04-from-find             act on what find finds
xargs-05-null                  handle names with spaces
redirect-01-append             add to the end of a file
redirect-02-input              read a file as input
redirect-03-errors             save the error messages
redirect-04-discard            throw the errors away
redirect-05-both               save output and errors together
redirect-06-both-short         save both with the short form
redirect-07-group              redirect several commands at once
redirect-08-heredoc            write lines straight from the shell
redirect-09-herestring         feed a string as input
pipe-01-chain                  pipe one command into another
pipe-02-errors-too             pipe the errors too
pipe-03-tee                    save and pass on at the same time
pipe-04-tee-append             append from a pipe
pipe-05-process-substitution   use a command's output as a file
expand-01-variable             store a value in a variable
expand-02-braces               mark where a variable name ends
expand-03-default              fall back to a default value
expand-04-command-substitution use a command's output in a line
expand-05-arithmetic           do arithmetic in the shell
expand-06-brace-list           make several names at once
expand-07-brace-range          make a numbered sequence
expand-08-glob-star            match file names with a star
expand-09-glob-question        match exactly one character
expand-10-glob-class           match a set of characters
expand-11-strip-suffix         cut the end off a value
expand-12-strip-prefix         cut the start off a value
expand-13-replace              replace text in a value
expand-14-length               get the length of a value
quote-01-single                keep text exactly as typed
quote-02-double                keep spaces in a line
quote-03-escape                escape one character
quote-04-filename-spaces       use a file name with spaces
quote-05-quote-variables       quote your variables
flow-01-and                    run a command only if the first worked
flow-02-or                     run a command only if the first failed
flow-03-exit-status            read the exit status
flow-04-if-file                test whether a file exists
flow-05-test-numbers           compare two numbers
flow-06-if-command             branch on any command
flow-07-for-list               repeat for each word
flow-08-for-files              repeat for each file
flow-09-for-counter            count with a loop
flow-10-while-read             read a file line by line
flow-11-read-fields            read fields into variables
flow-12-case                   choose by pattern
flow-13-function               name a piece of code
flow-14-all-arguments          loop over all arguments
script-01-run                  run a script file
script-02-arguments            give arguments to a script
script-03-trace                trace what a script runs
env-01-export                  pass a variable to programs
env-02-one-command             set a variable for one command
env-03-path                    add a folder to PATH
env-04-type                    find out what a command is
job-01-background              run a command in the background
job-02-suspend                 pause the command in front
job-03-bg                      resume a paused job in the background
job-04-fg                      bring a job back to the front
job-05-kill-job                end a job by its number
job-06-kill-pid                end a process by its PID
job-07-pkill                   end processes by name
hist-01-repeat-last            repeat the last command
hist-02-last-argument          reuse the last argument
hist-03-search                 search your history
hist-04-by-number              rerun a command by its number
rl-01-tab                      let the shell finish names
rl-02-line-start               fix the start of a command
bash-01-local                  keep a variable inside a function
bash-02-return-status          return success or failure
bash-03-function-output        store a function's result in a variable
bash-04-array-index            pick an element of an array
bash-05-array-loop             loop over an array
bash-06-array-length           count the elements of an array
bash-07-array-append           add elements to an array
bash-08-mapfile                read a file into an array
bash-09-assoc                  look up a value by name
bash-10-assoc-keys             go through all keys
bash-11-substring              take part of a value
bash-12-case                   change the case of a value
bash-13-regex                  match a pattern and pull out parts
bash-14-printf                 format numbers with printf
bash-15-source                 load variables from a file
bash-16-subshell               change folder only for a moment
bash-17-pipefail               notice a failure inside a pipe
bash-18-set-e                  stop a script at the first error
bash-19-trap                   clean up when a script exits
bash-20-getopts                read options in a script
bash-21-alias                  make a shortcut for a command
zsh-01-array-index             count array elements from 1
zsh-02-no-word-splitting       use a variable without quotes
zsh-03-recursive-glob          match files at any depth
zsh-04-glob-qualifier          match only folders
zsh-05-sort-qualifier          find the biggest file
zsh-06-no-match                allow a glob to match nothing
zsh-07-negation                match everything except a pattern
zsh-08-split-flag              split a value into an array
zsh-09-zmv                     rename many files at once
perm-01-add-execute            let the owner run a file
perm-02-remove                 hide a file from everyone else
perm-03-octal                  set permissions with a number
perm-04-recursive              change a whole folder tree
perm-05-umask                  choose the permissions of new files
perm-06-sticky                 let users delete only their own files
perm-07-setgid                 make new files inherit a folder's group
user-01-groups                 list a user's groups
user-02-passwd                 read a user's entry
user-03-useradd                create a user
user-04-add-to-group           add a user to a group
user-05-chown                  change a file's owner and group
user-06-chown-recursive        give a folder tree to a user
user-07-run-as                 run a command as another user
proc-01-pid                    find a process ID
proc-02-environ                read a process's environment
proc-03-cwd                    find a process's working folder
proc-04-open-file              find who holds a file open
proc-05-port                   find what listens on a port
svc-01-start                   start a service
svc-02-restart                 make a service read its new config
svc-03-journal                 read a service's log
svc-04-failed                  list failed services
svc-05-unit-setting            read a setting of a service
tar-01-create                  pack a folder into an archive
tar-02-list                    list what's in an archive
tar-03-extract                 unpack an archive
tar-04-extract-one             unpack only one file
tar-05-gzip                    pack and compress
tar-06-extract-to              unpack into another folder
gzip-01-compress               compress a file
gzip-02-read                   search a compressed file
diff-01-lines                  compare two files
diff-02-unified                compare in unified format
diff-03-folders                compare two folders
diff-04-patch                  apply a patch
lvm-01-volume                  make a logical volume
luks-01-open                   encrypt a disk
part-01-gpt                    partition a disk
part-02-esp                    make an EFI system partition
fs-01-mkfs                     make a filesystem
fs-02-mount                    mount a filesystem
fs-03-fstab                    mount a filesystem at boot
fs-04-wrong-disk               fix a mount that shows the wrong disk
lvm-02-extend                  grow a logical volume and its filesystem
lvm-03-stripe                  stripe a logical volume
lvm-04-df-too-small            fix a filesystem smaller than its volume
luks-02-add-key                add a passphrase to LUKS
luks-03-cipher                 read a LUKS header
luks-04-discards               open LUKS with TRIM
swap-01-on                     add swap
swap-02-resume                 set the hibernation resume device
swap-03-resume-offset          find a swap file's resume offset
imp-01-binds                   list what is bind-mounted
imp-02-not-persisted           keep a folder across wiped boots
raid-01-mirror                 make a RAID 1 mirror
raid-02-failed                 find the failed disk of an array
raid-03-replace                replace a failed RAID disk
dm-01-table                    read a device-mapper table
dm-02-linear                   map part of a disk with device-mapper
dm-03-io-error                 fix a device that returns I/O errors
blk-01-scheduler               change a disk's I/O scheduler
blk-02-read-only               make a disk read-only
blk-03-stats                   read a disk's I/O counters
blk-04-busy                    unmount a busy filesystem
blk-05-wipefs                  erase filesystem signatures
mod-01-parameter               set a module parameter
mod-02-load                    load a module
mod-03-unload                  unload a module
mod-04-used-by                 find who uses a module
mod-05-file                    find a module's file
mod-06-options                 set a module parameter for good
mod-07-blacklist               blacklist a module
mod-08-load-at-boot            load a module at boot
mod-09-wont-load               find why a module won't load
mod-10-no-wifi                 bring back a missing WiFi interface
drv-01-block-driver            find a disk's driver
drv-02-pci-driver              find a PCI device's driver
drv-03-udev-property           read a device's udev property
elf-01-interpreter             find a program's loader
elf-02-ldd                     find which library file a program uses
elf-03-glibc-version           find the glibc a program needs
sym-01-not-found               run a program that is not found
sym-02-missing-library         run a program missing a library
sym-03-exec-format             recognize a binary for another CPU
sym-04-noexec                  run a script on a noexec mount
sym-05-read-only               write to a read-only filesystem
sym-06-open-files              fix too many open files
sym-07-zombie                  get rid of a zombie process
udev-01-by-uuid                find a filesystem by UUID
udev-02-symlink                name a device with a udev rule
udev-03-broken-rule            fix a udev rule that does nothing
sysctl-01-read                 read a kernel setting
sysctl-02-write                change a kernel setting
sysctl-03-persist              keep a kernel setting after reboot
kern-01-cmdline                read the kernel command line
kern-02-release                find the kernel version
kern-03-meminfo                read the memory the kernel sees
kern-04-dmesg-denied           let users read the kernel log
kern-05-inotify                fix file watching
log-01-level                   show only kernel errors
log-02-time                    show kernel log times as dates
log-03-write                   write to the kernel log
oom-01-victim                  find what the OOM killer killed
oom-02-limit                   fix a service killed for memory
oops-01-trace                  read a kernel call trace
hang-01-unkillable             unblock a process stuck on a disk
cg-01-which                    find a process's cgroup
cg-02-memory-max               read a cgroup limit
cg-03-cpu-quota                limit a service's CPU
cg-04-run-limited              run a command with a memory limit
cg-05-slow-service             find why a service is slow
ns-01-unshare                  run a program in its own network
ns-02-lsns                     list namespaces
ns-03-nsenter                  look inside a namespace
cap-01-getcap                  read a file's capabilities
cap-02-setcap                  give a program a capability
cap-03-port-denied             let a service bind a low port
net-01-addr                    give an interface an address
net-02-route                   add a route
net-03-veth                    connect a namespace with a veth pair
net-04-bridge                  make a bridge
net-05-listening               find what port a service listens on
net-06-unreachable             fix an unreachable network
nft-01-chain                   create an nftables chain
nft-02-drop-port               drop traffic to a port
nft-03-set                     block addresses with a set
nft-04-masquerade              masquerade outgoing traffic
nft-05-blocked-port            find a firewall rule that blocks a port
nft-06-conntrack               read the connection tracking limit
trace-01-missing-file          find the file a program misses
trace-02-follow-forks          trace a program's child processes
trace-03-attach                find what a stuck process waits for
ltrace-01-getenv               find the variable a program reads
bpf-01-who-opens               catch who opens a file
bpf-02-prog-list               list the BPF programs in the kernel
perf-01-hot-function           find where a program spends its CPU
ftrace-01-event                turn on a kernel trace event
fw-01-missing                  fix a driver missing its firmware
fw-02-path                     find where the kernel looks for firmware
initrd-01-modules              look inside the initrd
sched-01-nice                  lower a running process's priority
sched-02-chrt                  give a process real-time priority
sched-03-ionice                lower a process's disk priority
mem-01-top-rss                 find the process using the most memory
mem-02-fincore                 see how much of a file is cached
mem-03-drop-caches             empty the page cache
mem-04-hugepages               reserve huge pages
vfs-01-inotifywait             catch a file that only exists briefly
uring-01-denied                fix a program denied io_uring
kvm-01-module                  find the KVM module a CPU needs
dbus-01-property               read a D-Bus property
dbus-02-call                   call a D-Bus method
polkit-01-pkaction             read a polkit action
polkit-02-rule                 allow an action with a polkit rule
pam-01-stack                   read a PAM stack
pam-02-expired                 fix a user who can't log in
nss-01-getent                  look up a user through NSS
nss-02-hosts                   fix a name that ignores /etc/hosts
logind-01-linger               keep a user's services after logout
sudo-01-rule                   allow one command with sudo
sudo-02-parse-error            fix a broken sudoers file
boot-01-default-target         find the default boot target
boot-02-blame                  find what slows down boot
boot-03-dependency             start a service whose dependency fails
fhs-01-tmpfs                   find what lives in RAM
seccomp-01-mode                check if a process is sandboxed by seccomp
seccomp-02-sigsys              fix a service killed by its syscall filter
tmpfiles-01-create             create a runtime folder at boot
```

Either way you are root in `/root`, and the task is shown when you arrive:

```
gym task     # show the task again
gym check    # run the challenge's check
gym answer   # flip the card: the explained solution
gym restart  # start over from a fresh copy, in a new shell (the VM reboots)
exit         # leave the sandbox (poweroff in the VM)
```

Every start is a fresh copy of the challenge, so you can always try again.

`nix run .#<id>-vm` plays any challenge in the VM, the drills too.

## Add a challenge

Make a folder `challenges/<id>/`. It is picked up automatically, and `<id>` is the name
you pass to `nix run .#<id>`.

```
challenges/<id>/
  default.nix    the challenge definition
  task.md        what the player sees: the front of the card
  README.md      the answer and why it works: the back of the card
  check.sh       decides whether the challenge is solved
  solution.sh    a reference solution, used by the self-test
  ...            optional: starting files, a machine.nix, data the check needs
```

`default.nix` is a plain attribute set:

```nix
{
  title = "Moving day for the database";
  difficulty = "easy";            # easy, medium or hard
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  files = [ ./app.conf ];         # optional: copied into /root at boot
  start = ./start;                # optional: a folder copied into /root at boot
  machine = import ./machine.nix; # optional: extra NixOS config (services, mounts, packages)
  disks = [ 512 512 ];            # optional: blank disks /dev/vda, /dev/vdb... in MiB
}
```

`files` and `start` suit challenges about editing files. `machine` is a NixOS module and suits
challenges about a running system: a service to debug, a full disk, a broken mount.
See `challenges/deleted-file-disk-full/machine.nix` for an example.

`disks` attaches blank virtual disks and the usual storage tools (parted, cryptsetup,
mdadm, mkfs...), for challenges about partitions, filesystems, LVM, RAID and LUKS.
The disks are temporary files, new and empty on every boot and after `gym restart`.

The runner follows from that: a challenge with a `machine` or `disks` boots the microVM, one
without runs in the sandbox. The sandbox has the same base tools as the VM, no
network, and nothing of your computer but a read-only `/nix/store`.

### The check

`gym check` runs `check` as root in `/root`, with `$CHALLENGE` set to the challenge
folder, so the check can read files such as an `expected.conf`. It can be any
executable (commit it with the executable bit set).

- Exit 0 means solved, anything else means not yet.
- The check prints its own feedback. The runner only adds `PASS` or `FAIL (check exited N)`.
- On failure, say what was expected and what was found:

```
failed: existing comments should stay as they are
  expected: 0 lines starting with '# #'
  got:      3 (the header was already a comment)

FAIL (check exited 1)
```

Drills, which ask for an exact output, can share `lib/drill-check.sh` as their check
(`check = ../../lib/drill-check.sh;`). It runs `solution.sh` on a fresh copy of
`start/` and compares every file there with the player's file of the same name in
`/root`. A file of `start/` that the solution deletes must be gone too. If the drill
folder has a file named `unordered`, lines are compared in any order.

### The answer

`README.md` is the back of the card, shown by `gym answer`. Give the solution first,
then explain why it works, the traps a player is likely to fall into, and a few
things to remember.

### Test it

`nix flake check` asserts, for every challenge, that the check fails on the untouched
challenge and passes after `solution.sh`. Sandbox challenges are tested in a plain
build step that takes seconds; VM challenges boot in the NixOS test driver. To test
one challenge:

```sh
nix build .#checks.x86_64-linux.<id> -L
```

Then play it once with `nix run .#<id>`.

## Layout

```
flake.nix          outputs: packages.<id> (sandbox or VM), packages.<id>-vm, checks.<id>
lib/default.nix    challenge loader, guest NixOS config, microVM, self-tests
lib/sandbox.nix    the bubblewrap sandbox
lib/gym.sh         the gym command
lib/drill-check.sh the check shared by the drills
challenges/<id>/   one folder per challenge
```
