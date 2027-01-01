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

Garbage collection keeps what most challenges share (base tools and editors, the
VM's base system, the C, Nix, git, storage, docs and graphics tools, about 4 GiB)
as long as the repo's dev shell is rooted: allow the `.envrc` once with direnv and
nix-direnv (`direnv allow`), or root it by hand with
`nix build .#infra -o .gym-infra`. Each challenge then only rebuilds its own small
additions after a collection.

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
shell-01       save a command's output to a file
grep-01        find lines that contain a word
grep-02        match regardless of case
grep-03        keep the lines that don't match
grep-04        count matching lines
grep-05        show where the matches are
grep-06        match whole words only
grep-07        match at the start of a line
grep-08        match at the end of a line
grep-09        remove empty lines
grep-10        match any one of several characters
grep-11        print only the part that matches
grep-12        pull out numbers of any length
grep-13        match one pattern or another
grep-14        search for text that looks like a pattern
grep-15        search several files at once
grep-16        hide the file names
grep-17        search a whole folder tree
grep-18        list which files match
grep-19        search only some kinds of files
grep-20        show the lines after a match
grep-21        show the lines around a match
sed-01         replace text in every line
sed-02         replace every match, not just the first
sed-03         replace paths: use another delimiter
sed-04         reuse the match in the replacement
sed-05         swap parts of a line
sed-06         replace only the nth match
sed-07         replace regardless of case
sed-08         delete matching lines
sed-09         delete a line by its number
sed-10         print only some lines
sed-11         print a range of lines
sed-12         print the lines between two patterns
sed-13         replace only on some lines
sed-14         insert a line before another
sed-15         add a line after another
sed-16         replace whole lines
sed-17         run several commands at once
sed-18         edit the file itself
sed-19         edit in place and keep a backup
awk-01         print the first field
awk-02         print any field
awk-03         print several fields, in any order
awk-04         print the last field
awk-05         count the fields on each line
awk-06         split on another character
awk-07         split on more than one character
awk-08         choose what goes between output fields
awk-09         select lines with a pattern
awk-10         act only on matching lines
awk-11         compare a field with a number
awk-12         match a field exactly
awk-13         match a pattern in one field
awk-14         combine conditions
awk-15         skip the header line
awk-16         add up a column
awk-17         average a column
awk-18         print something before the first line
awk-19         find the largest value
awk-20         count lines per value
awk-21         add up per value
awk-22         format the output
awk-23         use the length of a line
awk-24         change the case of a field
awk-25         replace text inside awk
head-01        keep the first lines
head-02        drop the last lines
tail-01        keep the last lines
tail-02        start from a given line
wc-01          count lines
wc-02          count words
wc-03          get only the number
cut-01         cut out characters
cut-02         cut out a field
cut-03         cut out several fields
cut-04         cut from a field to the end
tr-01          change characters into others
tr-02          delete characters
tr-03          squeeze repeated characters
tr-04          put each word on its own line
sort-01        sort lines
sort-02        sort backwards
sort-03        sort numbers by value
sort-04        sort by one column
sort-05        sort a CSV by a column
sort-06        sort and drop duplicates
sort-07        sort sizes like 2K and 1G
sort-08        sort ignoring case
uniq-01        collapse repeated lines
uniq-02        count repeated lines
uniq-03        keep only the repeated lines
uniq-04        keep only the lines that appear once
uniq-05        sort first, with a pipe
find-01        list everything in a tree
find-02        find files by name
find-03        find only folders
find-04        find a name in any case
find-05        stay near the top
find-06        find big files
find-07        find empty files
find-08        find what doesn't match
find-09        find one name or another
find-10        find by a folder in the path
find-11        delete what you find
find-12        run a command on each file
find-13        print your own format
xargs-01       turn lines into arguments
xargs-02       pass a few arguments at a time
xargs-03       put each line inside a command
xargs-04       act on what find finds
xargs-05       handle names with spaces
redirect-01    add to the end of a file
redirect-02    read a file as input
redirect-03    save the error messages
redirect-04    throw the errors away
redirect-05    save output and errors together
redirect-06    save both with the short form
redirect-07    redirect several commands at once
redirect-08    write lines straight from the shell
redirect-09    feed a string as input
pipe-01        pipe one command into another
pipe-02        pipe the errors too
pipe-03        save and pass on at the same time
pipe-04        append from a pipe
pipe-05        use a command's output as a file
expand-01      store a value in a variable
expand-02      mark where a variable name ends
expand-03      fall back to a default value
expand-04      use a command's output in a line
expand-05      do arithmetic in the shell
expand-06      make several names at once
expand-07      make a numbered sequence
expand-08      match file names with a star
expand-09      match exactly one character
expand-10      match a set of characters
expand-11      cut the end off a value
expand-12      cut the start off a value
expand-13      replace text in a value
expand-14      get the length of a value
quote-01       keep text exactly as typed
quote-02       keep spaces in a line
quote-03       escape one character
quote-04       use a file name with spaces
quote-05       quote your variables
flow-01        run a command only if the first worked
flow-02        run a command only if the first failed
flow-03        read the exit status
flow-04        test whether a file exists
flow-05        compare two numbers
flow-06        branch on any command
flow-07        repeat for each word
flow-08        repeat for each file
flow-09        count with a loop
flow-10        read a file line by line
flow-11        read fields into variables
flow-12        choose by pattern
flow-13        name a piece of code
flow-14        loop over all arguments
script-01      run a script file
script-02      give arguments to a script
script-03      trace what a script runs
env-01         pass a variable to programs
env-02         set a variable for one command
env-03         add a folder to PATH
env-04         find out what a command is
job-01         run a command in the background
job-02         pause the command in front
job-03         resume a paused job in the background
job-04         bring a job back to the front
job-05         end a job by its number
job-06         end a process by its PID
job-07         end processes by name
hist-01        repeat the last command
hist-02        reuse the last argument
hist-03        search your history
hist-04        rerun a command by its number
rl-01          let the shell finish names
rl-02          fix the start of a command
bash-01        keep a variable inside a function
bash-02        return success or failure
bash-03        store a function's result in a variable
bash-04        pick an element of an array
bash-05        loop over an array
bash-06        count the elements of an array
bash-07        add elements to an array
bash-08        read a file into an array
bash-09        look up a value by name
bash-10        go through all keys
bash-11        take part of a value
bash-12        change the case of a value
bash-13        match a pattern and pull out parts
bash-14        format numbers with printf
bash-15        load variables from a file
bash-16        change folder only for a moment
bash-17        notice a failure inside a pipe
bash-18        stop a script at the first error
bash-19        clean up when a script exits
bash-20        read options in a script
bash-21        make a shortcut for a command
zsh-01         count array elements from 1
zsh-02         use a variable without quotes
zsh-03         match files at any depth
zsh-04         match only folders
zsh-05         find the biggest file
zsh-06         allow a glob to match nothing
zsh-07         match everything except a pattern
zsh-08         split a value into an array
zsh-09         rename many files at once
perm-01        let the owner run a file
perm-02        hide a file from everyone else
perm-03        set permissions with a number
perm-04        change a whole folder tree
perm-05        choose the permissions of new files
perm-06        let users delete only their own files
perm-07        make new files inherit a folder's group
user-01        list a user's groups
user-02        read a user's entry
user-03        create a user
user-04        add a user to a group
user-05        change a file's owner and group
user-06        give a folder tree to a user
user-07        run a command as another user
proc-01        find process IDs by name
proc-02        read a process's environment
proc-03        find a process's working folder
proc-04        find who holds a file open
proc-05        find what listens on a port
svc-01         start a service
svc-02         make a service read its new config
svc-03         read a service's log
svc-04         list failed services
svc-05         read a setting of a service
tar-01         pack a folder into an archive
tar-02         list what's in an archive
tar-03         unpack an archive
tar-04         unpack only one file
tar-05         pack and compress
tar-06         unpack into another folder
gzip-01        compress a file
gzip-02        search a compressed file
diff-01        compare two files
diff-02        compare in unified format
diff-03        compare two folders
diff-04        apply a patch
ls-01          list hidden files too
ls-02          sort by size
ls-03          reverse the order
ls-04          list a whole tree
ls-05          list a folder, not its contents
ls-06          mark folders and links
cp-01          copy a folder
cp-02          copy several files into a folder
cp-03          copy without overwriting
mv-01          move files into a folder
mv-02          move without overwriting
rm-01          delete a folder
rm-02          delete a file whose name starts with a dash
mkdir-01       create nested folders
touch-01       set a file's time
truncate-01    empty a file without deleting it
ln-01          make a symbolic link
ln-02          make a hard link
ln-03          read where a link points
ln-04          make a link that works from its folder
ln-05          point a link somewhere else
cat-01         number the lines
cat-02         show invisible characters
tac-01         print a file backwards
stat-01        print chosen file details
file-01        find out what a file is
du-01          measure a folder
du-02          measure each folder one level down
df-01          see free disk space
df-02          find a filesystem's type
date-01        print the date your way
date-02        work out a date from today
date-03        turn a timestamp into a date
date-04        turn a date into a timestamp
date-05        convert a list of dates
path-01        take the file name off a path
path-02        take the folder off a path
path-03        get a clean absolute path
seq-01         count in steps
seq-02         pad numbers to the same width
seq-03         put numbers on one line
paste-01       put files side by side
paste-02       join files with a comma
paste-03       join all lines into one
comm-01        find the lines two lists share
comm-02        find lines only in one list
echo-01        write without a newline
sum-01         make checksums
sum-02         check files against checksums
kill-01        look up signal names
sys-01         find the kernel version
sys-02         count the CPUs
sys-03         see free memory
svc-06         stop a service
svc-07         ask whether services run
svc-08         ask whether services start at boot
svc-09         start a service at every boot
svc-10         enable and start in one command
svc-11         disable and stop in one command
svc-12         forbid a service from starting
svc-13         start a masked service
svc-14         list the running services
svc-15         list the enabled services
svc-16         print a unit file
svc-17         get a service's main PID
svc-18         load a changed unit file
svc-19         change a unit without editing it
svc-20         reload a service without restarting it
svc-21         find the boot target
svc-22         list what a unit pulls in
svc-23         send a signal to a service
svc-24         run a service as your own user
unit-01        write a service unit
unit-02        make a unit enableable
unit-03        restart a service when it crashes
unit-04        load a service's variables from a file
unit-05        run a service as another user
unit-06        run a one-time job as a service
unit-07        start one service after another
unit-08        check a unit file for mistakes
timer-01       list the timers
timer-02       read a calendar expression
timer-03       schedule a job with a timer
timer-04       run a timer's job now
journal-01     show only the messages
journal-02     show the last lines
journal-03     show the newest first
journal-04     show only errors
journal-05     search the messages
journal-06     show kernel messages
journal-07     list the boots
journal-08     filter by a journal field
journal-09     show a time window
journal-10     follow a log live
journal-11     see how big the journal is
journal-12     shrink the journal
journal-13     read the previous boot's log of a service
journal-14     read a boot by its ID
journal-15     see how long an earlier boot took
journal-16     find the boot that crashed
journal-17     find when a service started failing
sd-01          run a command as a temporary service
sd-02          run a command later
sd-03          find what slowed the boot
sd-04          create a folder at every boot
sd-05          change the hostname
sd-06          set the time zone
sd-07          read the system locale
sd-08          list login sessions
git-01         start a repository
git-02         see what changed, briefly
git-03         stage one file
git-04         stage everything, deletions too
git-05         commit with a message
git-06         see unstaged changes
git-07         see staged changes
git-08         list commits briefly
git-09         show the last few commits
git-10         print commits your way
git-11         filter commits by author
git-12         search commit messages
git-13         list the commits that touched a file
git-14         find when a line appeared
git-15         list commits on one branch only
git-16         read a file from an earlier commit
git-17         list the files a commit changed
git-18         find who last changed a line
git-19         search the files of an older commit
git-20         get a commit's full hash
git-21         count commits per author
git-22         throw away changes to a file
git-23         unstage a file
git-24         fix the last commit message
git-25         undo a commit, keep its changes
git-26         drop the last commits entirely
git-27         undo a pushed commit safely
git-28         bring back an older version of a file
git-29         recover a lost commit
git-30         delete untracked files
git-31         create a branch and switch to it
git-32         list the branches
git-33         list branches already merged
git-34         delete a merged branch
git-35         merge a branch
git-36         always make a merge commit
git-37         settle a conflict with their side
git-38         replay a branch on top of main
git-39         copy one commit to this branch
git-40         put changes aside
git-41         put aside new files too
git-42         bring changes back
git-43         ignore a kind of file
git-44         find why a file is ignored
git-45         stop tracking a file but keep it
git-46         list the tracked files
git-47         tag a release
git-48         make a git shortcut
git-49         find the commit that broke a test
git-50         copy a repository
git-51         connect a remote
git-52         push a new branch
git-53         see what's new on the server
git-54         pull without a merge commit
gcc-01         compile a program
gcc-02         compile without linking
gcc-03         build from several files
gcc-04         point gcc at a header folder
gcc-05         link a library
gcc-06         set a macro from the command line
gcc-07         turn on warnings
gcc-08         build with debug info
gcc-09         build an optimized program
gcc-10         see what the preprocessor makes
gcc-11         see the assembly
gcc-12         catch memory errors at run time
make-01        run one make target
make-02        see what make would run
make-03        run make in another folder
make-04        override a Makefile variable
make-05        build in parallel
make-06        rebuild everything
make-07        write a rule
make-08        fix a target that never runs
make-09        build any object file with one rule
make-10        keep building after a failure
gdb-01         find where a program crashes
gdb-02         stop at a function and print a value
gdb-03         debug a program that takes arguments
strace-01      see which files a program opens
strace-02      trace child processes too
strace-03      count system calls
ltrace-01      watch a program's library calls
valgrind-01    find leaked memory
valgrind-02    find a bad memory access
strings-01     find text inside a program
strings-02     show only long strings
nm-01          list the functions an object file defines
nm-02          list what an object file needs
readelf-01     read a program's ELF header
readelf-02     list the libraries a program needs
readelf-03     find a program's loader
readelf-04     list the sections
objdump-01     disassemble a function
objdump-02     disassemble in Intel syntax
objdump-03     dump one section's bytes
ldd-01         see which libraries a program loads
xxd-01         look at a file's bytes
xxd-02         dump only the first bytes
xxd-03         get plain hex
xxd-04         turn hex back into bytes
hexdump-01     dump bytes with hexdump
od-01          show characters and escapes
asm-01         assemble and link by hand
asm-02         change a system call
git-55         work on two branches at once
git-56         remove a worktree
git-57         clean up a worktree deleted by hand
git-58         clone only the latest commit
git-59         get the full history of a shallow clone
git-60         clone history without file contents
git-61         check out only one folder
git-62         add another repository as a submodule
git-63         fill in empty submodules
git-64         copy another repository into a folder
git-65         squash commits into one
git-66         fix an older commit message
git-67         remove a commit from the middle
git-68         fold a fix into an older commit
git-69         move a branch to another base
git-70         compare two versions of a branch
git-71         follow the history of a function
git-72         follow a file through a rename
git-73         find commits whose changes match a pattern
git-74         blame past a reformat
git-75         blame code that moved between files
git-76         always skip formatting commits in blame
git-77         attach a note to a commit
git-78         pack a repository into one file
git-79         turn commits into patch files
git-80         apply emailed patches as commits
git-81         apply a diff without committing
git-82         remove a file from all history
git-83         cut old history off
git-84         block a commit with a hook
git-85         require a ticket in every message
git-86         use the team's shared hooks
git-87         force line endings for some files
git-88         treat a file type as binary
git-89         find where a setting comes from
git-90         use another identity for some folders
git-91         overwrite a remote branch safely
git-92         delete a branch on the server
git-93         fetch a branch into a local branch
git-94         pack loose objects
git-95         find a dropped stash
git-96         read a raw commit object
git-97         compute a file's object hash
git-98         list a commit's files with their hashes
git-99         move a branch with plumbing
git-100        find where two branches split
git-101        list refs in your own format
git-102        count commits
git-103        look at an old commit without a branch
git-104        rescue commits made on a detached HEAD
git-105        make git remember conflict resolutions
module-01      declare an option
module-02      give an option a default
module-03      add to a list from another module
module-04      options and config in one module
module-05      make a shared value a fallback
module-06      win a conflicting definition
module-07      set a value only on some hosts
module-08      infinite recursion in a module
module-09      merge a fixed and a conditional part
module-10      put a list entry first
module-11      pass an extra argument to every module
module-12      import a module with an argument
module-13      declare an option per name
module-14      declare an enable switch
module-15      a value of the wrong type
module-16      an import that does not exist
nixlang-01     fall back when an attribute is missing
nixlang-02     take several attributes from a set
nixlang-03     an attribute that is not there
nixlang-04     use a variable as an attribute name
nixlang-05     find a syntax error
nixlang-06     add list entries only if
flake-01       make an input use your nixpkgs
flake-02       drop an input you don't need
flake-03       read one value from a flake
overlay-01     add a package with an overlay
overlay-02     infinite recursion in an overlay
overlay-03     change a package's build options
nixos-01       read a NixOS option's final value
nixos-02       allow only some unfree packages
facter-01      use a hardware report
facter-02      turn off one thing facter detects
nix-01         evaluate a Nix file
nix-02         print a value as JSON
nix-03         print a string without quotes
nix-04         transform a value on the command line
nix-05         force a whole value with nix-instantiate
nix-06         read an environment variable
nix-07         look up a package attribute
nix-08         read a package's description
nix-09         list a flake's outputs
nix-10         call a function from a flake
nix-11         find a package's derivation
nix-12         read a build recipe
nix-13         find a broken flake output
nix-14         pin a flake's inputs
nix-15         update one input
nixlang-07     test whether an attribute exists
nixlang-08     merge two sets
nixlang-09     merge nested sets deeply
nixlang-10     refer to other attributes of the same set
nixlang-11     put a number into a string
nixlang-12     write a multi-line string
nixlang-13     transform each element of a list
nixlang-14     keep matching elements
nixlang-15     sum a list
nixlang-16     list a set's keys
nixlang-17     transform each value of a set
nixlang-18     build a set from a list
nixlang-19     take named arguments with defaults
nixlang-20     accept extra arguments
nixlang-21     know which name wins
nixlang-22     use a list with a broken element
nixlang-23     catch an evaluation error
nixlang-24     read JSON
nixlang-25     split and join strings
nixlang-26     keep only some attributes
rg-01          search a tree
rg-02          search hidden and ignored files too
rg-03          ignore case only when the pattern is lowercase
rg-04          list only the files that match
rg-05          search only one language
rg-06          search only some paths
rg-07          print only the matched part
rg-08          show lines around each match
rg-09          match with a lookahead
rg-10          match across lines
rg-11          list the files rg would search
rg-12          search for text that starts with a dash
fd-01          find files by name
fd-02          find files by extension
fd-03          find only folders
fd-04          match a whole name with a glob
fd-05          run a command on each result
fd-06          leave a folder out
fzf-01         fuzzy-filter without the interface
fzf-02         match exact words
fzf-03         match only some columns
ast-grep-01    search code by structure
ast-grep-02    rewrite code by structure
ast-grep-03    match repeated code
jq-01          read a nested field
jq-02          print strings without quotes
jq-03          take each element of an array
jq-04          keep elements that match
jq-05          build a new array
jq-06          fill in missing values
jq-07          pass a shell value into jq
jq-08          count and list keys
jq-09          build new objects
jq-10          change a value in place
jq-11          remove a field
jq-12          group and count
jq-13          export as CSV
jq-14          combine many JSON documents
jq-15          turn an object into key-value pairs
jq-16          find where a value is
jq-17          fold values into one
jq-18          use jq's answer in a shell test
yq-01          read a value from YAML
yq-02          convert YAML to JSON
yq-03          edit a YAML file in place
yq-04          pick one document from many
sqlite-01      list the tables
sqlite-02      see how a table is defined
sqlite-03      run a query and get CSV
sqlite-04      join two tables
sqlite-05      load a CSV file into a table
sqlite-06      see whether a query uses an index
age-01         make an age key
age-02         get the public key back
age-03         encrypt a file to a public key
age-04         decrypt with your key
age-05         encrypt to text you can paste
ssh-to-age-01  turn an SSH host key into an age key
ssh-to-age-02  turn an SSH private key into an age identity
sops-01        decrypt a sops file
sops-02        point sops at a key file
sops-03        decrypt one value
sops-04        encrypt a new secret
sops-05        no matching creation rules
sops-06        let a new host decrypt old secrets
sops-07        change one value without an editor
sops-08        decrypt as the host, with its SSH key
gpg-01         make a GPG key in one command
gpg-02         import someone's public key
gpg-03         get a key's fingerprint for scripts
gpg-04         encrypt a file for someone
gpg-05         there is no assurance this key belongs to the named user
gpg-06         decrypt a file sent to you
gpg-07         sign a file
gpg-08         check which download was tampered with
gpg-09         export your public key
gpg-10         encrypt with a passphrase only
pass-01        start a password store
pass-02        save a password without a prompt
pass-03        generate a password
pass-04        store a password with extra lines
pass-05        use a store in another folder
pass-06        search inside encrypted entries
pass-07        keep a 2FA secret in pass
direnv-01      a blocked .envrc
direnv-02      set a variable for one folder
direnv-03      put a project's scripts on PATH
direnv-04      load a .env file
py-01          run Python from the command line
py-02          pretty-print JSON with Python
py-03          create a virtual environment
py-04          check a file's syntax without running it
py-05          import a module from another folder
py-06          run without assertions
py-07          run the tests
py-08          find where a program spends its time
py-09          stop a module from running on import
py-10          count the most common items
py-11          read CSV with quoted commas
py-12          read command-line options
py-13          group consecutive items
py-14          fix a shared default list
py-15          fix closures made in a loop
py-16          round money correctly
py-17          list files at any depth in Python
py-18          run a command and use its output
ps-01          find a process by its command line
ps-02          kill processes by exact name
ps-03          choose ps columns
ps-04          find the process using the most memory
ps-05          find a process's parent
ps-06          find who leaves a zombie
ps-07          see how long a process has run
ulimit-01      read the open-file limit
ulimit-02      read the hard limit
ulimit-03      limit one command only
sysctl-01      read a kernel setting
findmnt-01     find a mount's filesystem type
findmnt-02     find which mount holds a path
findmnt-03     check whether a mount is read-only
findmnt-04     find the device behind a mount
findmnt-05     list the mounts of one type
findmnt-06     find where a device is mounted
findmnt-07     list the read-only mounts
findmnt-08     get mount points without the tree
findmnt-09     read a mount as shell variables
findmnt-10     get a mount as JSON
findmnt-11     see a mount's size, like df
findmnt-12     hide the pseudo filesystems
findmnt-13     read fstab with findmnt
findmnt-14     find the broken fstab line
findmnt-15     tell if a folder is a mount point
findmnt-16     list every bind mount
findmnt-17     script the binds from /persist
vmstat-01      watch memory and CPU over time
top-01         take a snapshot with top
dmesg-01       show only kernel warnings and errors
dmesg-02       spot a killed process in the kernel log
sysctl-02      change a kernel setting now
free-01        read total memory
lsblk-01       list block devices
ssh-01         create an SSH key
ssh-02         show a key's fingerprint
ssh-03         rebuild a lost public key
ssh-04         change a key's passphrase
ssh-05         forget a changed host key
ssh-06         find which config value wins
ssh-07         add a host alias
ssh-08         reach a host through a bastion
ssh-09         fix permissions ssh rejects
ssh-10         load a key into an agent
ssh-11         sign a user certificate
ssh-12         read a certificate
ssh-13         restrict an authorized key
rsync-01       copy a folder's contents
rsync-02       mirror a folder
rsync-03       leave files out of a copy
rsync-04       copy only some files
rsync-05       copy files rsync thinks are unchanged
rsync-06       preview what rsync would change
tmux-01        start a session in the background
tmux-02        type into a session from a script
tmux-03        read what a pane shows
tmux-04        lay out windows and panes
tmux-05        list sessions in a script-friendly way
tmux-06        close one session
tmux-07        change an option on a running server
openssl-01     hash a file
openssl-02     generate a private key
openssl-03     make a self-signed certificate
openssl-04     read when a certificate expires
openssl-05     read a certificate's names
openssl-06     find the certificate a CA signed
openssl-07     find the key for a certificate
openssl-08     decrypt a file with a password
openssl-09     create a signing request
openssl-10     convert a certificate to DER
timeout-01     stop a command that hangs
timeout-02     stop a command that ignores TERM
flock-01       skip a job that is already running
parallel-01    run a command on many files at once
parallel-02    keep output in input order
parallel-03    build names from each argument
parallel-04    run every combination
hyperfine-01   compare two commands' speed
hyperfine-02   set warmup and run counts
hyperfine-03   benchmark across parameter values
watch-01       watch a command's output change
watch-02       wait until something changes
entr-01        rerun a build when files change
entr-02        restart a server when code changes
cron-01        schedule a job on weekdays
cron-02        run a job every 15 minutes
cron-03        fix a crontab line that breaks on %
cron-04        understand day of month plus day of week
gdb-04         inspect a caller's variables
gdb-05         stop only when a condition holds
gdb-06         find what changes a variable
gdb-07         get a function's return value
gdb-08         read a string from memory
gdb-09         print a heap array
gdb-10         read a core dump
gdb-11         change a running program's variable
gdb-12         log every call without stopping
gdb-13         check a struct's real layout
strace-04      trace a running process
strace-05      see a whole string strace cuts short
strace-06      see which file a write goes to
strace-07      test how a program handles a full disk
perf-01        count events for a command
perf-02        find the hot function
perf-03        measure run-to-run variation
gcc-13         build and use a static library
gcc-14         build and use a shared library
gcc-15         make a program find its library
gcc-16         fix a link that misses a symbol
gcc-17         list the compiler's built-in macros
make-11        rebuild when a header changes
make-12        capture a variable's value now
make-13        fix a recipe that loses its cd
make-14        use a shell variable in a recipe
make-15        stop a folder from forcing rebuilds
readelf-05     read where a program looks for libraries
readelf-06     read a binary's build ID
patchelf-01    point a binary at its libraries
patchelf-02    run a binary built for another distribution
nm-03          list what a shared library exports
cxxfilt-01     read C++ symbol names
addr2line-01   turn an address into a source line
size-01        read a program's section sizes
objcopy-01     ship a binary without its debug info
ld-01          override a library function
objdump-04     disassemble one function
ssh-14         run a command on a server
ssh-15         reach a server-only port through a tunnel
ssh-16         expose a local port on a server
ssh-17         browse through a server with a SOCKS proxy
ssh-18         use your keys from a server
ssh-19         share one connection between sessions
ssh-20         log in with a certificate
ssh-21         read the server's effective config
ssh-22         copy files over a non-default port
ssh-23         sync over ssh on another port
tmux-08        start a session in a folder
tmux-09        log a pane's output to a file
tmux-10        wait for a command in another session
tmux-11        tile a window's panes
tmux-12        type into every pane at once
tmux-13        restart a pane's command
tmux-14        see what runs in each window
tmux-15        attach to a session, creating it if needed
tmux-18        tell tmux the terminal does 24-bit color
tmux-19        let programs in tmux copy to the clipboard
tmux-20        let sequences pass through tmux
tmux-21        pass modified keys through tmux
bash-22        change a variable's case
bash-23        handle a glob that matches nothing
bash-24        match files at any depth with a glob
bash-25        delete all files but some
bash-26        read a last line without a newline
bash-27        keep a variable set inside a loop
bash-28        get the status of one command in a pipe
bash-29        catch a failure hidden by local
bash-30        set a variable by its name
bash-31        collect background jobs' statuses
bash-32        test a pattern on a name with spaces
bash-33        do arithmetic in other bases
bash-34        read a variable whose name is in another
bash-35        send a whole script's output to a log
bash-36        find the line where a script fails
bash-37        lint a script
bash-38        split a line into an array
bash-39        quote a string for reuse in a command
find-14        find files older than some days
find-15        find files changed after another
find-16        find world-writable files
find-17        skip folders while searching
find-18        run a command once for many files
find-19        find broken symlinks
find-20        find all hard links to a file
find-21        match whole paths with a regex
find-22        find files under a size
find-23        combine OR with an action
find-24        list a folder's direct entries
jq-19          pass a number into jq
jq-20          filter with a regex
jq-21          extract named parts of strings
jq-22          find a key at any depth
jq-23          sum over a stream of JSON lines
jq-24          sort by several keys
jq-25          keep going past bad values
jq-26          read an environment variable in jq
jq-27          rename every key
jq-28          format dates and tab-separated output
jq-29          test every element of an array
jq-30          change values at every depth
rg-13          search for a literal string
rg-14          print a captured group
rg-15          count matches, not lines
rg-16          skip a folder wherever it appears
rg-17          skip a folder in one place only
rg-18          search only in folders with a given name
rg-19          a glob that matches nothing
rg-20          an excluded folder that comes back
rg-21          an exclusion that stops working from another folder
rg-22          match a call with one exact argument
rg-23          a search that stops with an error
rg-24          a pattern that never reaches rg
sysctl-01      read a kernel setting
sysctl-02      change a kernel setting
lsblk-02       find a disk's exact size
lsblk-03       see what is on each disk
part-01        read a partition table
part-02        partition a disk
part-03        make an EFI system partition
fs-01          make a filesystem
fs-02          mount a filesystem
fs-03          unmount a filesystem
fs-04          mount a filesystem at boot
fs-05          fix a mount that shows the wrong disk
lvm-01         list the logical volumes
lvm-02         make a physical volume
lvm-03         make a volume group
lvm-04         make a logical volume
lvm-05         make a logical volume
lvm-06         grow a logical volume and its filesystem
lvm-07         stripe a logical volume
lvm-08         fix a filesystem smaller than its volume
luks-01        tell if a disk is encrypted
luks-02        open an encrypted disk
luks-03        lock an encrypted disk
luks-04        encrypt a disk
luks-05        add a passphrase to LUKS
luks-06        read a LUKS header
luks-07        open LUKS with TRIM
swap-01        show the swap in use
swap-02        add swap
swap-03        set the hibernation resume device
swap-04        find a swap file's resume offset
raid-01        read the RAID status
raid-02        make a RAID 1 mirror
raid-03        find the failed disk of an array
raid-04        replace a failed RAID disk
imp-01         list what is bind-mounted
imp-02         keep a folder across wiped boots
dm-01          read a device-mapper table
dm-02          map part of a disk with device-mapper
dm-03          fix a device that returns I/O errors
blk-01         change a disk's I/O scheduler
blk-02         make a disk read-only
blk-03         read a disk's I/O counters
blk-04         unmount a busy filesystem
blk-05         erase filesystem signatures
vfs-01         catch a file that only exists briefly
mod-01         check if a module is loaded
mod-02         read what a module is for
mod-03         load a module
mod-04         unload a module
mod-05         find who uses a module
mod-06         find a module's file
mod-07         set a module parameter
mod-08         set a module parameter for good
mod-09         stop a module from loading on its own
mod-10         load a module at boot
mod-11         find why a module won't load
mod-12         bring back a missing WiFi interface
drv-01         list the PCI devices
drv-02         find a disk's driver
drv-03         find a PCI device's driver
drv-04         read a device's udev property
udev-01        find a filesystem by UUID
udev-02        name a device with a udev rule
udev-03        fix a udev rule that does nothing
kern-01        read the kernel command line
kern-02        let users read the kernel log
kern-03        fix file watching
log-01         read the kernel log
log-02         show kernel log times as dates
log-03         write to the kernel log
oom-01         fix a service killed for memory
oops-01        read a kernel call trace
hang-01        unblock a process stuck on a disk
fw-01          fix a driver missing its firmware
fw-02          find where the kernel looks for firmware
initrd-01      look inside the initrd
boot-01        find what slows down boot
boot-02        start a service whose dependency fails
fhs-01         find what lives in RAM
tmpfiles-01    create a runtime folder at boot
elf-01         find the glibc a program needs
sym-01         run a program missing a library
sym-02         recognize a binary for another CPU
sym-03         run a script on a noexec mount
sym-04         write to a read-only filesystem
sym-05         fix too many open files
sym-06         get rid of a zombie process
cg-01          see a service's processes
cg-02          find a process's cgroup
cg-03          read a cgroup limit
cg-04          limit a service's CPU
cg-05          run a command with a memory limit
cg-06          find why a service is slow
cg-07          make a cgroup by hand
cg-08          move a process into a cgroup
cg-09          start a program inside a cgroup
cg-10          cap the number of processes in a cgroup
cg-11          limit a cgroup that has no limit files
cg-12          fix a cgroup that refuses a controller
cg-13          pause every process of a cgroup
cg-14          kill every process of a cgroup
cg-15          remove a cgroup
cg-16          find the service that hit its memory limit
cg-17          fix a service that crawls without using CPU
cg-18          fix a service that can't start its workers
slice-01       see which slice a service is in
slice-02       list the slices in use
slice-03       run a one-off command in a slice
slice-04       put a service in a slice
slice-05       give several services one shared memory limit
slice-06       find a nested slice in the cgroup tree
slice-07       put a service in a slice inside another
slice-08       stop everything in a slice
slice-09       list every process under a slice
slice-10       find the slice using the most memory
slice-11       share the CPU between two slices
slice-12       find why a service ignores its new slice
slice-13       fix a service killed without a limit of its own
slice-14       fix a CPU priority that has no effect
slice-15       limit all the processes of one user
slice-16       limit every user, whoever logs in
limit-01       run a command with a memory limit
limit-02       run a command with a CPU limit
limit-03       run a command that may start too many processes
limit-04       limit a command without being root
limit-05       limit a command in several ways, under a name
limit-06       slow a command down before it gets killed
limit-07       fix a memory limit that floods the swap
limit-08       fix a limited command that lost your shell's settings
limit-09       leave a limited job running without your terminal
limit-10       stop a command after a time, with all it started
limit-11       fix a pipeline that is only half limited
limit-12       fix a memory limit that each process gets anew
limit-13       raise the limit of a command that is running
limit-14       share one limit between commands started apart
limit-15       open a shell where everything is limited
limit-16       run a command that only gets spare CPU
limit-17       fix a limited command that only runs once
limit-18       change a limit of one running process
limit-19       put a limit on a process that already runs without one
limit-20       find out why a build in tmux ignores its memory limit
limit-21       limit a whole tmux session, with every pane you open in it
limit-22       fix a tmux session that is only limited on some days
ns-01          see which namespaces a process is in
ns-02          run a program in its own network
ns-03          list namespaces
ns-04          look inside a namespace
cap-01         read a process's capabilities
cap-02         read a file's capabilities
cap-03         give a program a capability
cap-04         let a service bind a low port
seccomp-01     check if a process is sandboxed by seccomp
seccomp-02     fix a service killed by its syscall filter
mem-01         find the process using the most memory
mem-02         see how much of a file is cached
mem-03         empty the page cache
mem-04         reserve huge pages
sched-01       lower a running process's priority
sched-02       give a process real-time priority
sched-03       lower a process's disk priority
uring-01       fix a program denied io_uring
kvm-01         find the KVM module a CPU needs
trace-01       find the file a program misses
ftrace-01      turn on a kernel trace event
bpf-01         catch who opens a file
bpf-02         list the BPF programs in the kernel
net-01         list the network interfaces
net-02         find an interface's address
net-03         read the routing table
net-04         bring an interface up
net-05         give an interface an address
net-06         add a route
net-07         connect a namespace with a veth pair
net-08         make a bridge
net-09         find what port a service listens on
net-10         fix an unreachable network
nft-01         list the firewall tables
nft-02         read the firewall rules
nft-03         add a firewall table
nft-04         delete a firewall table
nft-05         allow a port through the firewall
nft-06         create an nftables chain
nft-07         drop traffic to a port
nft-08         block addresses with a set
nft-09         masquerade outgoing traffic
nft-10         find a firewall rule that blocks a port
nft-11         read the connection tracking limit
dbus-01        list the services on D-Bus
dbus-02        read a D-Bus property
dbus-03        call a D-Bus method
polkit-01      check that polkit runs
polkit-02      list polkit actions
polkit-03      read a polkit action
polkit-04      allow an action with a polkit rule
pam-01         read a PAM stack
pam-02         fix a user who can't log in
nss-01         look up a user through NSS
nss-02         look up a host name
nss-03         read where names are looked up
nss-04         fix a name that ignores /etc/hosts
logind-01      list the login sessions
logind-02      keep a user's services after logout
sudo-01        see what a user may run with sudo
sudo-02        run a command as another user
sudo-03        give a user sudo
sudo-04        allow one command with sudo
sudo-05        fix a broken sudoers file
ltrace-02      find the variable a program reads
sysctl-03      keep a kernel setting after reboot
fork-01        count the processes of a pipeline
fork-02        run a script in your own shell
exec-01        let a wrapper become the program
exec-02        run a program as its owner
exec-03        keep a capability across exec
dup-01         send output and errors to one file
dup-02         see the dup2 behind a redirection
dup-03         see where a process writes
dup-04         stop a child inheriting a file
wait-01        find who adopts an orphan
pgrp-01        find a job's process group
sig-01         find which signal a process ignores
sig-02         keep a job alive after logout
sig-03         signal a whole process group
sig-04         wake a stopped process
sig-05         read a pipeline member's exit status
tty-01         find your terminal
stty-01        read every terminal setting
stty-02        turn off echo
stty-03        read the terminal size
stty-04        set the terminal size
stty-05        move the interrupt key
stty-06        read key by key
stty-07        type signal keys as characters
stty-08        stop background jobs that print
stty-09        free Ctrl-S from flow control
stty-10        save and restore terminal settings
tput-01        ask terminfo for the color count
tput-02        ask for the terminal width
tput-03        print in color with tput
tput-04        print in bold with tput
tput-05        move the cursor with tput
tput-06        use the alternate screen
tput-07        hide the cursor
infocmp-01     print a terminfo entry
infocmp-02     list capabilities one per line
infocmp-03     compare two terminal types
infocmp-04     show extended capabilities
infocmp-05     show long capability names
tic-01         compile a terminfo entry into ~/.terminfo
tic-02         keep extended capabilities
tic-03         list known terminal types
scriptcmd-01   record a terminal session
scriptcmd-02   capture a command as on a terminal
scriptcmd-03   record with timing
scriptcmd-04   replay a recording faster
esc-01         print a 256-color escape
esc-02         print a 24-bit color escape
esc-03         set the window title
esc-04         print a clickable link (OSC 8)
esc-05         overwrite the previous line
esc-06         change the cursor shape
locale-01      show the locale settings
locale-02      list installed locales
locale-03      count bytes in the C locale
foot-01        set foot's font
foot-02        keep more scrollback in foot
foot-03        change the TERM foot sets
foot-04        set foot's colors
foot-05        set foot's cursor
foot-06        rebind a foot key
vt-01          find the shown virtual terminal
vt-02          switch virtual terminals
vt-03          run a program on another VT
vt-04          start a login prompt on a VT
vt-05          find the serial console's getty
term-01        read a password without echo
term-02        react to a single key
term-03        draw a progress line in place
term-04        ship a terminfo entry to a server
term-05        detect the terminal's colors in a script
term-06        copy to the clipboard from anywhere (OSC 52)
term-07        report the directory to the terminal (OSC 7)
term-08        mark prompts for the terminal (OSC 133)
term-09        configure tmux for your terminal
term-10        color only on a terminal
term-11        typing is invisible
term-12        output runs like a staircase
term-13        Ctrl-C does nothing
term-14        Backspace prints ^?
term-15        the terminal shows garbage
term-16        unknown terminal type
term-17        editor colors look washed out
term-18        Esc lags inside tmux
term-19        the prompt overwrites itself
term-20        file names show as escapes
term-21        a background job stops
term-22        programs use the wrong size
term-23        foot rejects its config
fds-01         make a named pipe
fds-02         diff two outputs without temp files
fds-03         keep a file open in your shell
fds-04         find the other end of a pipe
fds-05         list the second archive of a stream
fds-06         finish an installer that is piped into sh
fds-07         split a stream of files
fds-08         find the rows a report loses
fds-09         repair a garbled log
fds-10         make an emptied log start over
fds-11         see how far a job has got
fds-12         send only the new lines of a log
cred-01        read a process's real and effective uid
cred-02        run a program without setuid powers
maps-01        list the libraries a process has loaded
maps-02        read a process's resident memory
clone-01       count a process's threads
clone-02       find a thread by its name
poll-01        see which system call a process waits in
pthread-01     wait for threads to finish
pthread-02     find a data race with ThreadSanitizer
pthread-03     fix a race with a mutex
pthread-04     wait on a condition variable
pthread-05     replace a thread-unsafe function
omp-01         build with OpenMP
omp-02         choose the number of OpenMP threads
omp-03         parallelize a loop
omp-04         sum in parallel with a reduction
omp-05         balance uneven loop iterations
bisect-01      bisect to the first bad generation
```

Drills in `anki/eval-only.txt` (most disk, kernel and platform drills) build, but
were never booted: their setup or check may still be wrong. Report what breaks.

Key drills train the keys of a program: an editor, lazygit. `gym open` starts the
program and logs the keys you press. `gym check` grades only the result, then shows
how many keys you used next to the intended solution's count, for you to compare.
To read the task again, suspend the program with Ctrl-Z, run `gym task`, and
resume it with `fg`. A shell that `gym open` starts has a red `(open)` prompt.
In order, from the basics:

```
vim-01         insert text
vim-02         append to a line
vim-03         open a new line
vim-04         delete a character
vim-05         delete a line
vim-06         move around
vim-07         move by words
vim-08         jump to the line's end
vim-09         go to a line
vim-10         search
vim-11         repeat with a count
vim-12         change a word
vim-13         replace one character
vim-14         jump to a character
vim-15         copy a line
vim-16         repeat the last change
vim-17         join lines
vim-18         change inside quotes
vim-19         change to the end of the line
vim-20         delete a paragraph
vim-21         uppercase a word
vim-22         increment a number
vim-23         indent a line
vim-24         insert on several lines
vim-25         substitute in every line
vim-26         substitute on some lines
vim-27         delete every matching line
vim-28         run normal keys on every line
vim-29         sort lines
vim-30         insert another file
vim-31         save some lines to a file
vim-32         paste the last yank
vim-33         use named registers
vim-34         record a macro
vim-35         edit several files
vim-36         split the window
vim-37         open another file
nvim-01        comment out a line
helix-01       insert text
helix-02       append to a line
helix-03       open a new line
helix-04       delete a character
helix-05       select a word
helix-06       select whole lines
helix-07       go to a line
helix-08       jump to the last line
helix-09       search
helix-10       copy a line
helix-11       replace characters
helix-12       select inside quotes
helix-13       surround with quotes
helix-14       change every match at once
helix-15       add cursors below
helix-16       filter through a command
helix-17       open a file with the picker
helix-18       record a macro
yazi-01        copy a file into a folder
yazi-02        make a folder and move into it
lazygit-01     commit a change
lazygit-02     commit one file
lazygit-03     stage everything
lazygit-04     discard a file's changes
lazygit-05     amend the last commit
lazygit-06     make a branch
lazygit-07     switch branches
lazygit-08     stash changes
lazygit-09     stage one hunk
lazygit-10     change a commit message
lazygit-11     merge a branch
lazygit-12     squash a commit
lazygit-13     cherry-pick a commit
tmux-16        split a pane
tmux-17        open a window
rl-03          search the history
rl-04          delete the word before the cursor
rl-05          reuse the last argument
```

Graphics drills open windows on your desktop, with OpenGL from Mesa's
llvmpipe on the CPU, so there is no GPU to set up. Start them from a terminal on
your desktop: the sandbox passes your Wayland or X11 display through for these
drills (the VM has none). `play ./main` or `play shader.frag` runs yours; a
`shader.vert` next to `shader.frag` is used as its vertex shader.

The GLSL drills use desktop GLSL 330. The `glsl-*-es-*` drills then cover what
differs in GLSL ES 1.00, the language of WebGL 1: a shader that starts with
`#version 100` runs on OpenGL ES 2.0, as in a browser.

Each drill has an official solution: `play --solution` runs it, `solution` prints
its code. `gym check` builds yours and runs it next to the official one in two
windows; you judge whether yours does the same. Their self-test only builds the
official solution.

```
raylib-01      draw a rectangle
raylib-04      draw a picture
raylib-05      move at a steady speed
raylib-08      move with the arrow keys
raylib-09      follow the mouse
raylib-10      count clicks
raylib-12      turn a rectangle
raylib-15      draw through a shader
raylib-16      set flags before the window
raylib-17      show a formatted number
raylib-18      follow the player with a camera
raylib-19      move toward a point
raylib-20      turn a vector
raylib-21      follow smoothly
raylib-22      keep a square inside the window
raylib-23      check a collision
raylib-24      find the mouse in the world
raylib-25      animate a sprite sheet
raylib-26      make a texture from an image
raylib-27      show a render texture the right way up
raylib-28      set a shader uniform
raylib-29      look at a cube in 3D
raylib-30      make a model from a mesh
raylib-31      orbit with a matrix
raylib-32      spin with a quaternion
raylib-33      turn smoothly between two orientations
raylib-34      read a text file
raylib-35      checksum a file
raylib-36      compress data
raylib-37      encode Base64
raylib-38      count files in a folder
raylib-39      split text
raylib-40      replay recorded input
raylib-41      transform with rlgl
raylib-42      tile a texture
raylib-43      give vertices texture coordinates
raylib-44      turn the view with a camera
raylib-45      zoom toward the mouse
raylib-46      use an orthographic camera
raylib-47      let raylib move the camera
raylib-48      draw into a render texture
raylib-49      swap the ping-pong textures
raylib-50      don't read the texture you write
raylib-51      store state in float texels
glsl-01        paint one color
glsl-02        fade across the window
glsl-03        draw a circle
glsl-04        animate with time
glsl-05        fix a vector size
glsl-06        blend two computed colors
glsl-08        reorder components
glsl-09        cut without if
glsl-10        soften an edge
glsl-11        repeat a pattern
glsl-12        sample a texture
glsl-13        turn a picture gray
glsl-14        WebGL 1: set a precision
glsl-15        WebGL 1: write the pixel color
glsl-16        WebGL 1: receive a varying
glsl-17        WebGL 1: sample a texture
glsl-18        WebGL 1: write floats as floats
glsl-19        WebGL 1: no % operator
glsl-20        leave pixels undrawn
glsl-21        index an array
glsl-22        use integer bit operations
glsl-23        read exact texels
glsl-24        WebGL 1: fill an array
glsl-25        WebGL 1: no round()
glsl-26        WebGL 1: enable derivatives
glsl-27        see the UVs as colors
glsl-28        scroll a texture
glsl-29        pixelate
glsl-30        wrap a picture on a sphere
glsl-31        place vertices with mvp
glsl-32        pass a value to the fragment shader
glsl-33        move a shape in the vertex shader
glsl-34        wave a mesh
glsl-35        rotate with a mat2
glsl-36        WebGL 1: write a vertex shader
glsl-37        read a neighbour texel
glsl-38        step the game of life
glsl-39        diffuse heat
glsl-40        keep particles in a texture
glsl-41        color the back of a face
glsl-42        number the vertices
glsl-43        spread instances apart
```

Either way you are root in `/root`, and the task is shown when you arrive:

```
gym task     # show the task again
gym open     # key drills: open the program (Ctrl-Z to step out, fg to go back)
gym check    # run the challenge's check
gym answer   # flip the card: the explained solution
gym restart  # start over from a fresh copy, in a new shell (the VM reboots)
exit         # leave the sandbox (poweroff in the VM)
```

Every start is a fresh copy of the challenge, so you can always try again.

Some terminal drills break your terminal on purpose (no echo, a lost Ctrl-C).
Leaving the sandbox, or `gym restart`, puts your terminal's settings back.

`nix run .#<id>-vm` plays any challenge in the VM, the drills too.

## Add a challenge

Make a folder `challenges/<id>/`. It is picked up automatically, and `<id>` is the name
you pass to `nix run .#<id>`.
A drill's id is `<tool>-<NN>` (`grep-07`), never with a slug: a slug tends to
name the answer.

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
  kind = "react";                 # optional: remember (default, one flag or option) or react (a gotcha or symptom)
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  files = [ ./app.conf ];         # optional: copied into /root at boot
  start = ./start;                # optional: a folder copied into /root at boot
  init = ./init.sh;               # optional: run in /root after the copy, e.g. to build a git repo
  tools = p: [ p.git ];           # optional: tools added to the base ones
  selfTest = false;               # optional: skip the self-test (only when Nix's build sandbox can't run it)
  machine = import ./machine.nix; # optional: extra NixOS config (services, mounts, packages)
  disks = [ 512 512 ];            # optional: blank disks /dev/vda, /dev/vdb... in MiB
  rebuild.prebuilt = [ ./solved.nix ];  # optional: a NixOS VM where nixos-rebuild works
  rebuild.generations = [ ./gen1.nix ]; # optional: older system generations in that VM
  display = true;                 # optional: the sandbox gets your desktop, for windows;
                                  # the self-test then only builds the tools
  env = { TERM = "xterm-kitty"; }; # optional: variables set in your shell, over the gym's own
  tty = true;                     # optional: the drill works on its terminal (stty, tput), so
                                  # the self-test runs on a pseudo-terminal
  ptrace = true;                  # optional: root in the sandbox may attach to processes it
                                  # didn't start (gdb -p, gcore, strace -p, /proc/PID/mem)
}
```

Files in `start/` keep their executable bit. Commit a script the player may run with the bit
set and a `#!` line, so `./script` works, unless making it executable is part of the drill.

`files` and `start` suit challenges about editing files. `machine` is a NixOS module and suits
challenges about a running system: a service to debug, a full disk, a broken mount.
See `challenges/deleted-file-disk-full/machine.nix` for an example.

`disks` attaches blank virtual disks and the usual storage tools (parted, cryptsetup,
mdadm, mkfs...), for challenges about partitions, filesystems, LVM, RAID and LUKS.
The disks are temporary files, new and empty on every boot and after `gym restart`.

`rebuild` boots a NixOS VM with Nix, a writable store and `start/configuration.nix`
(moved to /etc/nixos by the drill's init), where `nixos-rebuild switch`, `test`,
`boot` and `--rollback` really change the running system, offline: the systems
the drill expects (`prebuilt`) and its older generations are built on the host
beforehand. See `lib/rebuild-vm.nix`.

The runner follows from that: a challenge with a `machine`, `disks` or `rebuild` boots the microVM, one
without runs in the sandbox. The sandbox has the same base tools as the VM, no
network, and nothing of your computer but a read-only `/nix/store`.

Both set up vim, neovim and nano the same way, from `lib/editors/`: line numbers,
syntax colors, search highlighting, and four spaces for a tab, except where a
language has its own style (two spaces for Nix, YAML, JSON, JavaScript, shell;
real tabs for Makefiles and Go). Your own config is never read, so the gym is the
same everywhere, and keys and commands stay stock. Helix (`hx`) is there too, with
its own per-language defaults and four spaces for plain text and C.

Commands that open an editor (`crontab -e`, `git commit`, `visudo`, `systemctl
edit`) use their usual one. To get helix instead, start the sandbox with
`GYM_EDITOR=hx nix run '.#<id>'`, or `export EDITOR=hx` inside the gym.

### The check

`gym check` runs `check` as root in `/root`, with `$CHALLENGE` set to the challenge
folder, so the check can read files such as an `expected.conf`. It can be any
executable (commit it with the executable bit set).

- Exit 0 means solved, anything else means not yet. Exit 10 means the check only
  showed you something to judge yourself (the graphics drills); no verdict is added.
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
`/root`. A file of `start/` that the solution deletes must be gone too. Files inside
`.git` folders are not compared. If the drill
folder has a file named `unordered`, lines are compared in any order.

The Nix drills share `lib/nix-check.sh` instead. It runs `solution.sh` on a fresh
copy of `start/`, then evaluates the drill's `probe.nix` (a function of a folder's
path) on that copy and on `/root`; the same value means solved, however it is
written. They get Nix with `tools = p: [ (import ../../lib/nix.nix p) ];`, which
works offline in the sandbox: flakes on, `<nixpkgs>` set to the gym's nixpkgs, and
a throwaway store under `/tmp`.

The sops drills share `lib/sops-check.sh`: the drill lists in `encrypted` the files
that must end up encrypted, and holds in `keys/` the age key of each host that must
be able to decrypt them to the same content as the reference solution.

### Key drills

A drill about a program's keys, such as vim's, names the program and the keys of
its solution:

```nix
{
  title = "Change inside quotes";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  start = ./start;                # app.conf as it starts
  open = "vim app.conf";          # what gym open runs, in /root
  keys = [ "ci\"" "prod" "Escape" ":wq" "Enter" ];  # the solution, as tmux send-keys words
  tools = p: [ p.helix ];         # optional: extra packages
  init = ./init.sh;               # optional: run in /root after start, e.g. to make a git repo
}
```

`gym open` runs `open` in `/root` through `lib/keylog.py`, which passes your keys
to the program and logs them; Ctrl-Z suspends it like any program. `gym check` runs
`check` on the result, then counts the keys (`lib/count-keys.py`: an arrow or Alt-x
counts once, the terminal's own answers count zero) and shows them next to the
count of `keys`. The count never fails a drill. Keys add up over every `gym open`
until `gym restart`. A drill with `lib/drill-check.sh` puts the expected files in
`want/`, since it has no `solution.sh`. A drill that opens a shell can give it
`--rcfile ${../../lib/open.bashrc}` for the red `(open)` prompt.

The self-test runs `gym open` in a detached tmux, types `keys` into it one word at
a time, waits for the program to quit, runs the check, and makes sure the keys
were counted right.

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
lib/history.bash   saves what you type right away, for the checks that read it
lib/drill-check.sh the check shared by the drills
lib/nix-check.sh   the check shared by the Nix drills
lib/nix.nix        Nix for the Nix drills, offline
lib/sops-check.sh  the check shared by the sops drills
lib/keylog.py      gym open for key drills: logs your keys
lib/count-keys.py  counts them
lib/open.bashrc    the red (open) prompt
lib/graphics/      play, the official solution and the check for the graphics drills
challenges/<id>/   one folder per challenge
```
