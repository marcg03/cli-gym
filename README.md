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
ls-01-hidden                   list hidden files too
ls-02-by-size                  sort by size
ls-03-reverse                  reverse the order
ls-04-recursive                list a whole tree
ls-05-directory                list a folder, not its contents
ls-06-classify                 mark folders and links
cp-01-recursive                copy a folder
cp-02-into-folder              copy several files into a folder
cp-03-no-clobber               copy without overwriting
mv-01-into-folder              move files into a folder
mv-02-no-clobber               move without overwriting
rm-01-recursive                delete a folder
rm-02-dash-name                delete a file whose name starts with a dash
mkdir-01-parents               create nested folders
touch-01-date                  set a file's time
truncate-01-empty              empty a file without deleting it
ln-01-symlink                  make a symbolic link
ln-02-hard                     make a hard link
ln-03-readlink                 read where a link points
ln-04-relative                 make a link that works from its folder
ln-05-repoint                  point a link somewhere else
cat-01-number                  number the lines
cat-02-show-all                show invisible characters
tac-01-reverse                 print a file backwards
stat-01-format                 print chosen file details
file-01-type                   find out what a file is
du-01-summary                  measure a folder
du-02-depth                    measure each folder one level down
df-01-human                    see free disk space
df-02-type                     find a filesystem's type
date-01-format                 print the date your way
date-02-relative               work out a date from today
date-03-from-epoch             turn a timestamp into a date
date-04-to-epoch               turn a date into a timestamp
date-05-many                   convert a list of dates
path-01-basename               take the file name off a path
path-02-dirname                take the folder off a path
path-03-realpath               get a clean absolute path
seq-01-step                    count in steps
seq-02-width                   pad numbers to the same width
seq-03-separator               put numbers on one line
paste-01-columns               put files side by side
paste-02-delimiter             join files with a comma
paste-03-serial                join all lines into one
comm-01-common                 find the lines two lists share
comm-02-only-first             find lines only in one list
echo-01-no-newline             write without a newline
sum-01-hash                    make checksums
sum-02-verify                  check files against checksums
kill-01-signal-names           look up signal names
sys-01-kernel                  find the kernel version
sys-02-cpus                    count the CPUs
sys-03-memory                  see free memory
svc-06-stop                    stop a service
svc-07-is-active               ask whether services run
svc-08-is-enabled              ask whether services start at boot
svc-09-enable                  start a service at every boot
svc-10-enable-now              enable and start in one command
svc-11-disable-now             disable and stop in one command
svc-12-mask                    forbid a service from starting
svc-13-unmask                  start a masked service
svc-14-list-running            list the running services
svc-15-list-unit-files         list the enabled services
svc-16-cat                     print a unit file
svc-17-main-pid                get a service's main PID
svc-18-daemon-reload           load a changed unit file
svc-19-drop-in                 change a unit without editing it
svc-20-reload                  reload a service without restarting it
svc-21-default-target          find the boot target
svc-22-dependencies            list what a unit pulls in
svc-23-kill-signal             send a signal to a service
svc-24-user-unit               run a service as your own user
unit-01-write                  write a service unit
unit-02-install                make a unit enableable
unit-03-restart                restart a service when it crashes
unit-04-environment-file       load a service's variables from a file
unit-05-user                   run a service as another user
unit-06-oneshot                run a one-time job as a service
unit-07-after                  start one service after another
unit-08-verify                 check a unit file for mistakes
timer-01-list                  list the timers
timer-02-calendar              read a calendar expression
timer-03-write                 schedule a job with a timer
timer-04-run-now               run a timer's job now
journal-01-messages-only       show only the messages
journal-02-last-lines          show the last lines
journal-03-reverse             show the newest first
journal-04-priority            show only errors
journal-05-grep                search the messages
journal-06-kernel              show kernel messages
journal-07-boots               list the boots
journal-08-field               filter by a journal field
journal-09-since               show a time window
journal-10-follow              follow a log live
journal-11-disk-usage          see how big the journal is
journal-12-vacuum              shrink the journal
journal-13-previous-boot       read the previous boot's log of a service
journal-14-boot-id             read a boot by its ID
journal-15-boot-time           see how long an earlier boot took
journal-16-unclean             find the boot that crashed
journal-17-first-failure       find when a service started failing
sd-01-run                      run a command as a temporary service
sd-02-run-later                run a command later
sd-03-blame                    find what slowed the boot
sd-04-tmpfiles                 create a folder at every boot
sd-05-hostnamectl              change the hostname
sd-06-timedatectl              set the time zone
sd-07-localectl                read the system locale
sd-08-loginctl                 list login sessions
git-01-init                    start a repository
git-02-status-short            see what changed, briefly
git-03-add-one                 stage one file
git-04-add-all                 stage everything, deletions too
git-05-commit                  commit with a message
git-06-diff                    see unstaged changes
git-07-diff-staged             see staged changes
git-08-log-oneline             list commits briefly
git-09-log-count               show the last few commits
git-10-log-format              print commits your way
git-11-log-author              filter commits by author
git-12-log-grep                search commit messages
git-13-log-file                list the commits that touched a file
git-14-log-pickaxe             find when a line appeared
git-15-range                   list commits on one branch only
git-16-show-old-file           read a file from an earlier commit
git-17-show-files              list the files a commit changed
git-18-blame                   find who last changed a line
git-19-grep                    search the tracked files
git-20-rev-parse               get a commit's full hash
git-21-shortlog                count commits per author
git-22-restore                 throw away changes to a file
git-23-unstage                 unstage a file
git-24-amend                   fix the last commit message
git-25-reset-soft              undo a commit, keep its changes
git-26-reset-hard              drop the last commits entirely
git-27-revert                  undo a pushed commit safely
git-28-restore-old             bring back an older version of a file
git-29-reflog                  recover a lost commit
git-30-clean                   delete untracked files
git-31-branch-create           create a branch and switch to it
git-32-branch-list             list the branches
git-33-branch-merged           list branches already merged
git-34-branch-delete           delete a merged branch
git-35-merge                   merge a branch
git-36-merge-no-ff             always make a merge commit
git-37-conflict-theirs         settle a conflict with their side
git-38-rebase                  replay a branch on top of main
git-39-cherry-pick             copy one commit to this branch
git-40-stash                   put changes aside
git-41-stash-untracked         put aside new files too
git-42-stash-pop               bring changes back
git-43-ignore                  ignore a kind of file
git-44-check-ignore            find why a file is ignored
git-45-rm-cached               stop tracking a file but keep it
git-46-ls-files                list the tracked files
git-47-tag                     tag a release
git-48-alias                   make a git shortcut
git-49-bisect                  find the commit that broke a test
git-50-clone                   copy a repository
git-51-remote-add              connect a remote
git-52-push-upstream           push a new branch
git-53-fetch                   see what's new on the server
git-54-pull-rebase             pull without a merge commit
gcc-01-output                  compile a program
gcc-02-compile-only            compile without linking
gcc-03-several-files           build from several files
gcc-04-include-path            point gcc at a header folder
gcc-05-link-library            link a library
gcc-06-define                  set a macro from the command line
gcc-07-warnings                turn on warnings
gcc-08-debug-info              build with debug info
gcc-09-optimize                build an optimized program
gcc-10-preprocess              see what the preprocessor makes
gcc-11-assembly                see the assembly
gcc-12-sanitizer               catch memory errors at run time
make-01-target                 run one make target
make-02-dry-run                see what make would run
make-03-directory              run make in another folder
make-04-variable               override a Makefile variable
make-05-jobs                   build in parallel
make-06-always                 rebuild everything
make-07-write-rule             write a rule
make-08-phony                  fix a target that never runs
make-09-pattern-rule           build any object file with one rule
make-10-keep-going             keep building after a failure
gdb-01-backtrace               find where a program crashes
gdb-02-break-print             stop at a function and print a value
gdb-03-args                    debug a program that takes arguments
strace-01-trace-open           see which files a program opens
strace-02-follow               trace child processes too
strace-03-summary              count system calls
ltrace-01-library-calls        watch a program's library calls
valgrind-01-leak               find leaked memory
valgrind-02-invalid            find a bad memory access
strings-01-find-text           find text inside a program
strings-02-min-length          show only long strings
nm-01-defined                  list the functions an object file defines
nm-02-undefined                list what an object file needs
readelf-01-header              read a program's ELF header
readelf-02-needed              list the libraries a program needs
readelf-03-interpreter         find a program's loader
readelf-04-sections            list the sections
objdump-01-disassemble         disassemble a function
objdump-02-intel               disassemble in Intel syntax
objdump-03-section             dump one section's bytes
ldd-01-libraries               see which libraries a program loads
xxd-01-dump                    look at a file's bytes
xxd-02-length                  dump only the first bytes
xxd-03-plain                   get plain hex
xxd-04-reverse                 turn hex back into bytes
hexdump-01-canonical           dump bytes with hexdump
od-01-chars                    show characters and escapes
asm-01-assemble-link           assemble and link by hand
asm-02-syscall                 change a system call
git-55-worktree-add            work on two branches at once
git-56-worktree-remove         remove a worktree
git-57-worktree-prune          clean up a worktree deleted by hand
git-58-shallow-clone           clone only the latest commit
git-59-unshallow               get the full history of a shallow clone
git-60-partial-clone           clone history without file contents
git-61-sparse-checkout         check out only one folder
git-62-submodule-add           add another repository as a submodule
git-63-submodule-update        fill in empty submodules
git-64-subtree                 copy another repository into a folder
git-65-squash                  squash commits into one
git-66-reword                  fix an older commit message
git-67-drop                    remove a commit from the middle
git-68-fixup-autosquash        fold a fix into an older commit
git-69-rebase-onto             move a branch to another base
git-70-range-diff              compare two versions of a branch
git-71-log-line                follow the history of a function
git-72-log-follow              follow a file through a rename
git-73-log-regex               find commits whose changes match a pattern
git-74-blame-whitespace        blame past a reformat
git-75-blame-moved             blame code that moved between files
git-76-ignore-revs-file        always skip formatting commits in blame
git-77-notes                   attach a note to a commit
git-78-bundle                  pack a repository into one file
git-79-format-patch            turn commits into patch files
git-80-am                      apply emailed patches as commits
git-81-apply                   apply a diff without committing
git-82-filter-branch           remove a file from all history
git-83-replace-graft           cut old history off
git-84-pre-commit-hook         block a commit with a hook
git-85-commit-msg-hook         require a ticket in every message
git-86-hooks-path              use the team's shared hooks
git-87-eol                     force line endings for some files
git-88-binary-attr             treat a file type as binary
git-89-config-origin           find where a setting comes from
git-90-include-if              use another identity for some folders
git-91-force-with-lease        overwrite a remote branch safely
git-92-delete-remote-branch    delete a branch on the server
git-93-fetch-refspec           fetch a branch into a local branch
git-94-gc                      pack loose objects
git-95-fsck-lost               find a dropped stash
git-96-cat-file                read a raw commit object
git-97-hash-object             compute a file's object hash
git-98-ls-tree                 list a commit's files with their hashes
git-99-update-ref              move a branch with plumbing
git-100-merge-base             find where two branches split
git-101-for-each-ref           list refs in your own format
git-102-count                  count commits
git-103-detach                 look at an old commit without a branch
git-104-save-detached-work     rescue commits made on a detached HEAD
git-105-rerere                 make git remember conflict resolutions
module-01-declare-option       declare an option
module-02-default              give an option a default
module-03-list-merge           add to a list from another module
module-04-config-section       options and config in one module
module-05-mkdefault            make a value a default
module-06-mkforce              force a value
module-07-mkif                 set a value only on some hosts
module-08-infinite-recursion   infinite recursion in a module
module-09-mkmerge              merge a fixed and a conditional part
module-10-mkbefore             put a list entry first
module-11-specialargs          pass an extra argument to every module
module-12-curried              import a module with an argument
module-13-submodule            declare an option per name
module-14-enable-option        declare an enable switch
module-15-type-error           a value of the wrong type
module-16-missing-import       an import that does not exist
nixlang-01-or-default          fall back when an attribute is missing
nixlang-02-inherit-from        take several attributes from a set
nixlang-03-missing-attribute   an attribute that is not there
nixlang-04-dynamic-attr        use a variable as an attribute name
nixlang-05-parse               find a syntax error
nixlang-06-optionals           add list entries only if
flake-01-follows               make an input use your nixpkgs
flake-02-drop-input            drop an input you don't need
flake-03-eval-attr             read one value from a flake
overlay-01-add                 add a package with an overlay
overlay-02-prev                infinite recursion in an overlay
overlay-03-override            change a package's build options
nixos-01-eval-option           read a NixOS option's final value
nixos-02-unfree                allow only some unfree packages
facter-01-report               use a hardware report
facter-02-detected             turn off one thing facter detects
nix-01-eval-file               evaluate a Nix file
nix-02-eval-json               print a value as JSON
nix-03-eval-raw                print a string without quotes
nix-04-apply                   transform a value on the command line
nix-05-strict                  force a whole value with nix-instantiate
nix-06-impure-env              read an environment variable
nix-07-nixpkgs-attr            look up a package attribute
nix-08-meta                    read a package's description
nix-09-flake-show              list a flake's outputs
nix-10-flake-function          call a function from a flake
nix-11-drv-path                find a package's derivation
nix-12-derivation-show         read a build recipe
nix-13-flake-check             find a broken flake output
nix-14-flake-lock              pin a flake's inputs
nix-15-flake-update-input      update one input
nixlang-07-has-attr            test whether an attribute exists
nixlang-08-update              merge two sets
nixlang-09-update-shallow      merge nested sets deeply
nixlang-10-rec                 refer to other attributes of the same set
nixlang-11-tostring            put a number into a string
nixlang-12-multiline           write a multi-line string
nixlang-13-map                 transform each element of a list
nixlang-14-filter              keep matching elements
nixlang-15-fold                sum a list
nixlang-16-attr-names          list a set's keys
nixlang-17-map-attrs           transform each value of a set
nixlang-18-list-to-attrs       build a set from a list
nixlang-19-set-pattern         take named arguments with defaults
nixlang-20-ellipsis            accept extra arguments
nixlang-21-with-scope          know which name wins
nixlang-22-lazy                use a list with a broken element
nixlang-23-try-eval            catch an evaluation error
nixlang-24-json                read JSON
nixlang-25-string-functions    split and join strings
nixlang-26-filter-attrs        keep only some attributes
rg-01-search                   search a tree
rg-02-everything               search hidden and ignored files too
rg-03-smart-case               ignore case only when the pattern is lowercase
rg-04-files-with-matches       list only the files that match
rg-05-type                     search only one language
rg-06-glob                     search only some paths
rg-07-only-matching            print only the matched part
rg-08-context                  show lines around each match
rg-09-lookaround               match with a lookahead
rg-10-multiline                match across lines
rg-11-files                    list the files rg would search
rg-12-dash-pattern             search for text that starts with a dash
fd-01-find                     find files by name
fd-02-extension                find files by extension
fd-03-type                     find only folders
fd-04-glob                     match a whole name with a glob
fd-05-exec                     run a command on each result
fd-06-exclude                  leave a folder out
fzf-01-filter                  fuzzy-filter without the interface
fzf-02-exact                   match exact words
fzf-03-nth                     match only some columns
ast-grep-01-find               search code by structure
ast-grep-02-rewrite            rewrite code by structure
ast-grep-03-metavar            match repeated code
jq-01-field                    read a nested field
jq-02-raw                      print strings without quotes
jq-03-iterate                  take each element of an array
jq-04-select                   keep elements that match
jq-05-map                      build a new array
jq-06-default                  fill in missing values
jq-07-arg                      pass a shell value into jq
jq-08-keys-length              count and list keys
jq-09-construct                build new objects
jq-10-update                   change a value in place
jq-11-del                      remove a field
jq-12-group                    group and count
jq-13-csv                      export as CSV
jq-14-slurp                    combine many JSON documents
jq-15-to-entries               turn an object into key-value pairs
jq-16-paths                    find where a value is
jq-17-reduce                   fold values into one
jq-18-exit-status              use jq's answer in a shell test
yq-01-read                     read a value from YAML
yq-02-to-json                  convert YAML to JSON
yq-03-in-place                 edit a YAML file in place
yq-04-documents                pick one document from many
sqlite-01-tables               list the tables
sqlite-02-schema               see how a table is defined
sqlite-03-query-csv            run a query and get CSV
sqlite-04-join                 join two tables
sqlite-05-import               load a CSV file into a table
sqlite-06-query-plan           see whether a query uses an index
age-01-keygen                  make an age key
age-02-public-key              get the public key back
age-03-encrypt                 encrypt a file to a public key
age-04-decrypt                 decrypt with your key
age-05-armor                   encrypt to text you can paste
ssh-to-age-01-recipient        turn an SSH host key into an age key
ssh-to-age-02-identity         turn an SSH private key into an age identity
sops-01-decrypt                decrypt a sops file
sops-02-key-file               point sops at a key file
sops-03-extract                decrypt one value
sops-04-encrypt                encrypt a new secret
sops-05-no-matching-rule       no matching creation rules
sops-06-updatekeys             let a new host decrypt old secrets
sops-07-set                    change one value without an editor
sops-08-ssh-host-key           decrypt as the host, with its SSH key
gpg-01-gen-key                 make a GPG key in one command
gpg-02-import                  import someone's public key
gpg-03-fingerprint             get a key's fingerprint for scripts
gpg-04-encrypt                 encrypt a file for someone
gpg-05-untrusted               there is no assurance this key belongs to the named user
gpg-06-decrypt                 decrypt a file sent to you
gpg-07-sign                    sign a file
gpg-08-verify                  check which download was tampered with
gpg-09-export                  export your public key
gpg-10-symmetric               encrypt with a passphrase only
pass-01-init                   start a password store
pass-02-insert                 save a password without a prompt
pass-03-generate               generate a password
pass-04-multiline              store a password with extra lines
pass-05-store-dir              use a store in another folder
pass-06-grep                   search inside encrypted entries
pass-07-otp                    keep a 2FA secret in pass
direnv-01-allow                a blocked .envrc
direnv-02-export               set a variable for one folder
direnv-03-path-add             put a project's scripts on PATH
direnv-04-dotenv               load a .env file
py-01-one-liner                run Python from the command line
py-02-json-tool                pretty-print JSON with Python
py-03-venv                     create a virtual environment
py-04-syntax-check             check a file's syntax without running it
py-05-pythonpath               import a module from another folder
py-06-optimize                 run without assertions
py-07-unittest                 run the tests
py-08-profile                  find where a program spends its time
py-09-main-guard               stop a module from running on import
py-10-counter                  count the most common items
py-11-csv                      read CSV with quoted commas
py-12-argparse                 read command-line options
py-13-groupby                  group consecutive items
py-14-mutable-default          fix a shared default list
py-15-late-binding             fix closures made in a loop
py-16-rounding                 round money correctly
py-17-pathlib                  walk files with pathlib
py-18-subprocess               run a command and use its output
ps-01-pgrep                    find a process by its command line
ps-02-pkill-exact              kill processes by exact name
ps-03-columns                  choose ps columns
ps-04-sort-mem                 find the process using the most memory
ps-05-parent                   find a process's parent
ps-06-zombie                   find who leaves a zombie
ps-07-elapsed                  see how long a process has run
ulimit-01-open-files           read the open-file limit
ulimit-02-hard                 read the hard limit
ulimit-03-subshell             limit one command only
sysctl-01-read                 read a kernel setting
findmnt-01-type                find a mount's filesystem type
findmnt-02-target              find which mount holds a path
findmnt-03-options             check whether a mount is read-only
findmnt-04-source              find the device behind a mount
findmnt-05-type                list the mounts of one type
findmnt-06-device              find where a device is mounted
findmnt-07-option              list the read-only mounts
findmnt-08-raw                 get mount points without the tree
findmnt-09-pairs               read a mount as shell variables
findmnt-10-json                get a mount as JSON
findmnt-11-df                  see a mount's size, like df
findmnt-12-real                hide the pseudo filesystems
findmnt-13-fstab               read fstab with findmnt
findmnt-14-verify              find the broken fstab line
findmnt-15-mountpoint          tell if a folder is a mount point
findmnt-16-binds               list every bind mount
findmnt-17-persist-binds       script the binds from /persist
vmstat-01-sample               watch memory and CPU over time
top-01-batch                   take a snapshot with top
dmesg-01-level                 show only kernel warnings and errors
dmesg-02-oom                   spot a killed process in the kernel log
sysctl-02-write                change a kernel setting now
free-01-total                  read total memory
lsblk-01-disks                 list block devices
ssh-01-keygen                  create an SSH key
ssh-02-fingerprint             show a key's fingerprint
ssh-03-pubkey                  rebuild a lost public key
ssh-04-passphrase              change a key's passphrase
ssh-05-known-hosts             forget a changed host key
ssh-06-first-match             find which config value wins
ssh-07-host-alias              add a host alias
ssh-08-proxyjump               reach a host through a bastion
ssh-09-permissions             fix permissions ssh rejects
ssh-10-agent                   load a key into an agent
ssh-11-sign-cert               sign a user certificate
ssh-12-read-cert               read a certificate
ssh-13-restrict-key            restrict an authorized key
rsync-01-trailing-slash        copy a folder's contents
rsync-02-delete                mirror a folder
rsync-03-exclude               leave files out of a copy
rsync-04-only-md               copy only some files
rsync-05-checksum              copy files rsync thinks are unchanged
rsync-06-dry-run               preview what rsync would change
tmux-01-detached               start a session in the background
tmux-02-send-keys              type into a session from a script
tmux-03-capture                read what a pane shows
tmux-04-windows-panes          lay out windows and panes
tmux-05-format                 list sessions in a script-friendly way
tmux-06-kill-session           close one session
tmux-07-option                 change an option on a running server
openssl-01-digest              hash a file
openssl-02-genkey              generate a private key
openssl-03-self-signed         make a self-signed certificate
openssl-04-expiry              read when a certificate expires
openssl-05-san                 read a certificate's names
openssl-06-verify              find the certificate a CA signed
openssl-07-key-match           find the key for a certificate
openssl-08-decrypt             decrypt a file with a password
openssl-09-csr                 create a signing request
openssl-10-der                 convert a certificate to DER
timeout-01-status              stop a command that hangs
timeout-02-kill                stop a command that ignores TERM
flock-01-nonblock              skip a job that is already running
parallel-01-basic              run a command on many files at once
parallel-02-keep-order         keep output in input order
parallel-03-replace            build names from each argument
parallel-04-combine            run every combination
hyperfine-01-compare           compare two commands' speed
hyperfine-02-runs              set warmup and run counts
hyperfine-03-scan              benchmark across parameter values
watch-01-diff                  watch a command's output change
watch-02-until-change          wait until something changes
entr-01-rerun                  rerun a build when files change
entr-02-restart                restart a server when code changes
cron-01-weekdays               schedule a job on weekdays
cron-02-step                   run a job every 15 minutes
cron-03-percent                fix a crontab line that breaks on %
cron-04-dom-dow                understand day of month plus day of week
gdb-04-frame                   inspect a caller's variables
gdb-05-condition               stop only when a condition holds
gdb-06-watch                   find what changes a variable
gdb-07-finish                  get a function's return value
gdb-08-examine                 read a string from memory
gdb-09-array                   print a heap array
gdb-10-core                    read a core dump
gdb-11-attach                  change a running program's variable
gdb-12-dprintf                 log every call without stopping
gdb-13-sizeof                  check a struct's real layout
strace-04-attach               trace a running process
strace-05-strsize              see a whole string strace cuts short
strace-06-fd-paths             see which file a write goes to
strace-07-inject               test how a program handles a full disk
perf-01-stat                   count events for a command
perf-02-record                 find the hot function
perf-03-repeat                 measure run-to-run variation
gcc-13-static-lib              build and use a static library
gcc-14-shared-lib              build and use a shared library
gcc-15-rpath                   make a program find its library
gcc-16-link-order              fix a link that misses a symbol
gcc-17-predefined              list the compiler's built-in macros
make-11-header-deps            rebuild when a header changes
make-12-simple-var             capture a variable's value now
make-13-one-shell              fix a recipe that loses its cd
make-14-dollar                 use a shell variable in a recipe
make-15-order-only             stop a folder from forcing rebuilds
readelf-05-runpath             read where a program looks for libraries
readelf-06-build-id            read a binary's build ID
patchelf-01-rpath              point a binary at its libraries
patchelf-02-interpreter        run a binary built for another distribution
nm-03-dynamic                  list what a shared library exports
cxxfilt-01-demangle            read C++ symbol names
addr2line-01-line              turn an address into a source line
size-01-sections               read a program's section sizes
objcopy-01-split-debug         ship a binary without its debug info
ld-01-preload                  override a library function
objdump-04-function            disassemble one function
ssh-14-remote-command          run a command on a server
ssh-15-local-forward           reach a server-only port through a tunnel
ssh-16-remote-forward          expose a local port on a server
ssh-17-socks                   browse through a server with a SOCKS proxy
ssh-18-agent-forward           use your keys from a server
ssh-19-multiplex               share one connection between sessions
ssh-20-cert-login              log in with a certificate
ssh-21-sshd-config             read the server's effective config
ssh-22-scp-port                copy files over a non-default port
ssh-23-rsync-port              sync over ssh on another port
tmux-08-start-dir              start a session in a folder
tmux-09-pipe-pane              log a pane's output to a file
tmux-10-wait-for               wait for a command in another session
tmux-11-layout                 tile a window's panes
tmux-12-sync-panes             type into every pane at once
tmux-13-respawn                restart a pane's command
tmux-14-current-command        see what runs in each window
tmux-15-attach-or-create       attach to a session, creating it if needed
tmux-18-rgb                    tell tmux the terminal does 24-bit color
tmux-19-clipboard              let programs in tmux copy to the clipboard
tmux-20-passthrough            let sequences pass through tmux
tmux-21-extended-keys          pass modified keys through tmux
bash-22-case                   change a variable's case
bash-23-nullglob               handle a glob that matches nothing
bash-24-globstar               match files at any depth with a glob
bash-25-extglob                delete all files but some
bash-26-last-line              read a last line without a newline
bash-27-pipe-subshell          keep a variable set inside a loop
bash-28-pipestatus             get the status of one command in a pipe
bash-29-local-status           catch a failure hidden by local
bash-30-nameref                set a variable by its name
bash-31-wait-status            collect background jobs' statuses
bash-32-double-bracket         test a pattern on a name with spaces
bash-33-bases                  do arithmetic in other bases
bash-34-indirect               read a variable whose name is in another
bash-35-exec-redirect          send a whole script's output to a log
bash-36-xtrace                 find the line where a script fails
bash-37-shellcheck             lint a script
bash-38-read-array             split a line into an array
bash-39-printf-q               quote a string for reuse in a command
find-14-mtime                  find files older than some days
find-15-newer                  find files changed after another
find-16-perm                   find world-writable files
find-17-prune                  skip folders while searching
find-18-exec-plus              run a command once for many files
find-19-broken-links           find broken symlinks
find-20-samefile               find all hard links to a file
find-21-regex                  match whole paths with a regex
find-22-size-round             find files under a size
find-23-or-exec                combine OR with an action
find-24-mindepth               list a folder's direct entries
jq-19-argjson                  pass a number into jq
jq-20-test                     filter with a regex
jq-21-capture                  extract named parts of strings
jq-22-recursive                find a key at any depth
jq-23-inputs                   sum over a stream of JSON lines
jq-24-sort-keys                sort by several keys
jq-25-try                      keep going past bad values
jq-26-env                      read an environment variable in jq
jq-27-with-entries             rename every key
jq-28-tsv-dates                format dates and tab-separated output
jq-29-all                      test every element of an array
jq-30-walk                     change values at every depth
rg-13-fixed                    search for a literal string
rg-14-replace                  print a captured group
rg-15-count-matches            count matches, not lines
sysctl-01-read                 read a kernel setting
sysctl-02-write                change a kernel setting
lsblk-02-size                  find a disk's exact size
lsblk-03-fstype                see what is on each disk
part-01-read                   read a partition table
part-02-gpt                    partition a disk
part-03-esp                    make an EFI system partition
fs-01-mkfs                     make a filesystem
fs-02-mount                    mount a filesystem
fs-03-umount                   unmount a filesystem
fs-04-fstab                    mount a filesystem at boot
fs-05-wrong-disk               fix a mount that shows the wrong disk
lvm-01-list                    list the logical volumes
lvm-02-pv                      make a physical volume
lvm-03-vg                      make a volume group
lvm-04-lv                      make a logical volume
lvm-05-volume                  make a logical volume
lvm-06-extend                  grow a logical volume and its filesystem
lvm-07-stripe                  stripe a logical volume
lvm-08-df-too-small            fix a filesystem smaller than its volume
luks-01-is-encrypted           tell if a disk is encrypted
luks-02-open                   open an encrypted disk
luks-03-close                  lock an encrypted disk
luks-04-format                 encrypt a disk
luks-05-add-key                add a passphrase to LUKS
luks-06-cipher                 read a LUKS header
luks-07-discards               open LUKS with TRIM
swap-01-show                   show the swap in use
swap-02-on                     add swap
swap-03-resume                 set the hibernation resume device
swap-04-resume-offset          find a swap file's resume offset
raid-01-mdstat                 read the RAID status
raid-02-mirror                 make a RAID 1 mirror
raid-03-failed                 find the failed disk of an array
raid-04-replace                replace a failed RAID disk
imp-01-binds                   list what is bind-mounted
imp-02-not-persisted           keep a folder across wiped boots
dm-01-table                    read a device-mapper table
dm-02-linear                   map part of a disk with device-mapper
dm-03-io-error                 fix a device that returns I/O errors
blk-01-scheduler               change a disk's I/O scheduler
blk-02-read-only               make a disk read-only
blk-03-stats                   read a disk's I/O counters
blk-04-busy                    unmount a busy filesystem
blk-05-wipefs                  erase filesystem signatures
vfs-01-inotifywait             catch a file that only exists briefly
mod-01-loaded                  check if a module is loaded
mod-02-describe                read what a module is for
mod-03-load                    load a module
mod-04-unload                  unload a module
mod-05-used-by                 find who uses a module
mod-06-file                    find a module's file
mod-07-parameter               set a module parameter
mod-08-options                 set a module parameter for good
mod-09-blacklist               blacklist a module
mod-10-load-at-boot            load a module at boot
mod-11-wont-load               find why a module won't load
mod-12-no-wifi                 bring back a missing WiFi interface
drv-01-lspci                   list the PCI devices
drv-02-block-driver            find a disk's driver
drv-03-pci-driver              find a PCI device's driver
drv-04-udev-property           read a device's udev property
udev-01-by-uuid                find a filesystem by UUID
udev-02-symlink                name a device with a udev rule
udev-03-broken-rule            fix a udev rule that does nothing
kern-01-cmdline                read the kernel command line
kern-02-dmesg-denied           let users read the kernel log
kern-03-inotify                fix file watching
log-01-read                    read the kernel log
log-02-time                    show kernel log times as dates
log-03-write                   write to the kernel log
oom-01-limit                   fix a service killed for memory
oops-01-trace                  read a kernel call trace
hang-01-unkillable             unblock a process stuck on a disk
fw-01-missing                  fix a driver missing its firmware
fw-02-path                     find where the kernel looks for firmware
initrd-01-modules              look inside the initrd
boot-01-blame                  find what slows down boot
boot-02-dependency             start a service whose dependency fails
fhs-01-tmpfs                   find what lives in RAM
tmpfiles-01-create             create a runtime folder at boot
elf-01-glibc-version           find the glibc a program needs
sym-01-missing-library         run a program missing a library
sym-02-exec-format             recognize a binary for another CPU
sym-03-noexec                  run a script on a noexec mount
sym-04-read-only               write to a read-only filesystem
sym-05-open-files              fix too many open files
sym-06-zombie                  get rid of a zombie process
cg-01-tree                     see a service's processes
cg-02-which                    find a process's cgroup
cg-03-memory-max               read a cgroup limit
cg-04-cpu-quota                limit a service's CPU
cg-05-run-limited              run a command with a memory limit
cg-06-slow-service             find why a service is slow
ns-01-own                      see which namespaces a process is in
ns-02-unshare                  run a program in its own network
ns-03-lsns                     list namespaces
ns-04-nsenter                  look inside a namespace
cap-01-process                 read a process's capabilities
cap-02-getcap                  read a file's capabilities
cap-03-setcap                  give a program a capability
cap-04-port-denied             let a service bind a low port
seccomp-01-mode                check if a process is sandboxed by seccomp
seccomp-02-sigsys              fix a service killed by its syscall filter
mem-01-top-rss                 find the process using the most memory
mem-02-fincore                 see how much of a file is cached
mem-03-drop-caches             empty the page cache
mem-04-hugepages               reserve huge pages
sched-01-nice                  lower a running process's priority
sched-02-chrt                  give a process real-time priority
sched-03-ionice                lower a process's disk priority
uring-01-denied                fix a program denied io_uring
kvm-01-module                  find the KVM module a CPU needs
trace-01-missing-file          find the file a program misses
ftrace-01-event                turn on a kernel trace event
bpf-01-who-opens               catch who opens a file
bpf-02-prog-list               list the BPF programs in the kernel
net-01-links                   list the network interfaces
net-02-addrs                   find an interface's address
net-03-routes                  read the routing table
net-04-link-up                 bring an interface up
net-05-addr                    give an interface an address
net-06-route                   add a route
net-07-veth                    connect a namespace with a veth pair
net-08-bridge                  make a bridge
net-09-listening               find what port a service listens on
net-10-unreachable             fix an unreachable network
nft-01-tables                  list the firewall tables
nft-02-ruleset                 read the firewall rules
nft-03-add-table               add a firewall table
nft-04-delete-table            delete a firewall table
nft-05-accept-port             allow a port through the firewall
nft-06-chain                   create an nftables chain
nft-07-drop-port               drop traffic to a port
nft-08-set                     block addresses with a set
nft-09-masquerade              masquerade outgoing traffic
nft-10-blocked-port            find a firewall rule that blocks a port
nft-11-conntrack               read the connection tracking limit
dbus-01-list                   list the services on D-Bus
dbus-02-property               read a D-Bus property
dbus-03-call                   call a D-Bus method
polkit-01-running              check that polkit runs
polkit-02-actions              list polkit actions
polkit-03-pkaction             read a polkit action
polkit-04-rule                 allow an action with a polkit rule
pam-01-stack                   read a PAM stack
pam-02-expired                 fix a user who can't log in
nss-01-getent                  look up a user through NSS
nss-02-lookup-host             look up a host name
nss-03-nsswitch                read where names are looked up
nss-04-hosts                   fix a name that ignores /etc/hosts
logind-01-sessions             list the login sessions
logind-02-linger               keep a user's services after logout
sudo-01-list                   see what a user may run with sudo
sudo-02-as-user                run a command as another user
sudo-03-wheel                  give a user sudo
sudo-04-rule                   allow one command with sudo
sudo-05-parse-error            fix a broken sudoers file
ltrace-02-getenv               find the variable a program reads
sysctl-03-persist              keep a kernel setting after reboot
fork-01-pipeline               count the processes of a pipeline
fork-02-source                 run a script in your own shell
exec-01-builtin                let a wrapper become the program
exec-02-setuid                 run a program as its owner
exec-03-ambient                keep a capability across exec
dup-01-order                   send output and errors to one file
dup-02-dup2                    see the dup2 behind a redirection
dup-03-proc-fd                 see where a process writes
dup-04-cloexec                 stop a child inheriting a file
wait-01-orphan                 find who adopts an orphan
pgrp-01-pgid                   find a job's process group
sig-01-ignored                 find which signal a process ignores
sig-02-nohup                   keep a job alive after logout
sig-03-kill-group              signal a whole process group
sig-04-stopped                 wake a stopped process
sig-05-sigpipe                 read a pipeline member's exit status
tty-01-controlling             find your terminal
stty-01-all                    read every terminal setting
stty-02-echo                   turn off echo
stty-03-size                   read the terminal size
stty-04-set-size               set the terminal size
stty-05-intr                   move the interrupt key
stty-06-icanon                 read key by key
stty-07-isig                   type signal keys as characters
stty-08-tostop                 stop background jobs that print
stty-09-ixon                   free Ctrl-S from flow control
stty-10-save                   save and restore terminal settings
tput-01-colors                 ask terminfo for the color count
tput-02-cols                   ask for the terminal width
tput-03-setaf                  print in color with tput
tput-04-bold                   print in bold with tput
tput-05-cup                    move the cursor with tput
tput-06-smcup                  use the alternate screen
tput-07-civis                  hide the cursor
infocmp-01-entry               print a terminfo entry
infocmp-02-one-per-line        list capabilities one per line
infocmp-03-diff                compare two terminal types
infocmp-04-extended            show extended capabilities
infocmp-05-long-names          show long capability names
tic-01-user-dir                compile a terminfo entry into ~/.terminfo
tic-02-extended                keep extended capabilities
tic-03-toe                     list known terminal types
scriptcmd-01-record            record a terminal session
scriptcmd-02-command           capture a command as on a terminal
scriptcmd-03-timing            record with timing
scriptcmd-04-replay            replay a recording faster
esc-01-color-256               print a 256-color escape
esc-02-truecolor               print a 24-bit color escape
esc-03-title                   set the window title
esc-04-link                    print a clickable link (OSC 8)
esc-05-overwrite-line          overwrite the previous line
esc-06-cursor-shape            change the cursor shape
locale-01-show                 show the locale settings
locale-02-installed            list installed locales
locale-03-one-command          count bytes in the C locale
foot-01-font                   set foot's font
foot-02-scrollback             keep more scrollback in foot
foot-03-term                   change the TERM foot sets
foot-04-colors                 set foot's colors
foot-05-cursor                 set foot's cursor
foot-06-key-binding            rebind a foot key
vt-01-fgconsole                find the shown virtual terminal
vt-02-chvt                     switch virtual terminals
vt-03-openvt                   run a program on another VT
vt-04-getty                    start a login prompt on a VT
vt-05-serial-console           find the serial console's getty
term-01-password               read a password without echo
term-02-keypress               react to a single key
term-03-progress               draw a progress line in place
term-04-ship-terminfo          ship a terminfo entry to a server
term-05-detect-truecolor       detect the terminal's colors in a script
term-06-osc52                  copy to the clipboard from anywhere (OSC 52)
term-07-osc7                   report the directory to the terminal (OSC 7)
term-08-osc133                 mark prompts for the terminal (OSC 133)
term-09-tmux-conf              configure tmux for your terminal
term-10-isatty                 color only on a terminal
term-11-no-echo                typing is invisible
term-12-staircase              output runs like a staircase
term-13-ctrl-c-dead            Ctrl-C does nothing
term-14-backspace              Backspace prints ^?
term-15-garbage                the terminal shows garbage
term-16-unknown-terminal       unknown terminal type
term-17-washed-out-colors      editor colors look washed out
term-18-esc-lag                Esc lags inside tmux
term-19-prompt-wrap            the prompt overwrites itself
term-20-c-locale               file names show as escapes
term-21-stopped-job            a background job stops
term-22-wrong-size             programs use the wrong size
term-23-foot-config            foot rejects its config
fds-01-fifo                    make a named pipe
fds-02-procsubst               diff two outputs without temp files
fds-03-exec-open               keep a file open in your shell
fds-04-pipe-peer               find the other end of a pipe
cred-01-uids                   read a process's real and effective uid
cred-02-no-new-privs           run a program without setuid powers
maps-01-libs                   list the libraries a process has loaded
maps-02-rss                    read a process's resident memory
clone-01-threads               count a process's threads
clone-02-tid                   find a thread by its name
poll-01-blocked                see which system call a process waits in
pthread-01-join                wait for threads to finish
pthread-02-tsan                find a data race with ThreadSanitizer
pthread-03-mutex               fix a race with a mutex
pthread-04-condvar             wait on a condition variable
pthread-05-reentrant           replace a thread-unsafe function
omp-01-build                   build with OpenMP
omp-02-num-threads             choose the number of OpenMP threads
omp-03-parallel-for            parallelize a loop
omp-04-reduction               sum in parallel with a reduction
omp-05-schedule                balance uneven loop iterations
bisect-01-generations          bisect to the first bad generation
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
vim-01-insert                  insert text
vim-02-append                  append to a line
vim-03-open-line               open a new line
vim-04-delete-char             delete a character
vim-05-delete-line             delete a line
vim-06-move                    move around
vim-07-word                    move by words
vim-08-line-end                jump to the line's end
vim-09-go-to-line              go to a line
vim-10-search                  search
vim-11-count                   repeat with a count
vim-12-change-word             change a word
vim-13-replace-char            replace one character
vim-14-find-char               jump to a character
vim-15-yank-put                copy a line
vim-16-dot                     repeat the last change
vim-17-join                    join lines
vim-18-change-inside           change inside quotes
vim-19-change-to-end           change to the end of the line
vim-20-paragraph               delete a paragraph
vim-21-uppercase               uppercase a word
vim-22-increment               increment a number
vim-23-indent                  indent a line
vim-24-visual-block            insert on several lines
vim-25-substitute              substitute in every line
vim-26-substitute-range        substitute on some lines
vim-27-global                  delete every matching line
vim-28-normal                  run normal keys on every line
vim-29-sort                    sort lines
vim-30-read-file               insert another file
vim-31-write-range             save some lines to a file
vim-32-yank-register           paste the last yank
vim-33-named-registers         use named registers
vim-34-macro                   record a macro
vim-35-next-file               edit several files
vim-36-split                   split the window
vim-37-edit-another            open another file
nvim-01-comment                comment out a line
helix-01-insert                insert text
helix-02-append                append to a line
helix-03-open-line             open a new line
helix-04-delete-char           delete a character
helix-05-select-word           select a word
helix-06-select-lines          select whole lines
helix-07-go-to-line            go to a line
helix-08-file-end              jump to the last line
helix-09-search                search
helix-10-yank-paste            copy a line
helix-11-replace-char          replace characters
helix-12-inside-quotes         select inside quotes
helix-13-surround              surround with quotes
helix-14-select-matches        change every match at once
helix-15-multi-cursor          add cursors below
helix-16-pipe                  filter through a command
helix-17-file-picker           open a file with the picker
helix-18-macro                 record a macro
yazi-01-copy                   copy a file into a folder
yazi-02-new-folder             make a folder and move into it
lazygit-01-commit              commit a change
lazygit-02-commit-one          commit one file
lazygit-03-stage-all           stage everything
lazygit-04-discard             discard a file's changes
lazygit-05-amend               amend the last commit
lazygit-06-new-branch          make a branch
lazygit-07-switch-branch       switch branches
lazygit-08-stash               stash changes
lazygit-09-stage-hunk          stage one hunk
lazygit-10-reword              change a commit message
lazygit-11-merge               merge a branch
lazygit-12-squash              squash a commit
lazygit-13-cherry-pick         cherry-pick a commit
tmux-16-split-keys             split a pane
tmux-17-window-keys            open a window
rl-03-reverse-search           search the history
rl-04-kill-word                delete the word before the cursor
rl-05-last-argument            reuse the last argument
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
raylib-01-rectangle            draw a rectangle
raylib-04-texture              draw a picture
raylib-05-move                 move at a steady speed
raylib-08-keys                 move with the arrow keys
raylib-09-mouse                follow the mouse
raylib-10-click                count clicks
raylib-12-rotate               turn a rectangle
raylib-15-shader               draw through a shader
raylib-16-config-flags         set flags before the window
raylib-17-text-format          show a number with TextFormat
raylib-18-camera-follow        follow the player with a camera
raylib-19-move-toward          move toward a point
raylib-20-rotate-vector        turn a vector
raylib-21-lerp                 follow smoothly with Lerp
raylib-22-clamp                stay inside with Clamp
raylib-23-collision            check a collision
raylib-24-screen-to-world      find the mouse in the world
raylib-25-sprite               animate a sprite sheet
raylib-26-image                make a texture from an image
raylib-27-render-texture       show a render texture the right way up
raylib-28-shader-uniform       set a shader uniform
raylib-29-camera3d             look at a cube in 3D
raylib-30-model                make a model from a mesh
raylib-31-matrix               orbit with a matrix
raylib-32-quaternion           spin with a quaternion
raylib-33-slerp                turn smoothly with slerp
raylib-34-file-text            read a text file
raylib-35-crc32                checksum a file
raylib-36-compress             compress data
raylib-37-base64               encode Base64
raylib-38-directory            count files in a folder
raylib-39-text-split           split text
raylib-40-replay               replay recorded input
raylib-41-rlgl                 transform with rlgl
raylib-42-tile                 tile a texture
raylib-43-texcoords            give vertices texture coordinates
raylib-44-camera-rotation      turn the view with a camera
raylib-45-zoom-mouse           zoom toward the mouse
raylib-46-orthographic         use an orthographic camera
raylib-47-update-camera        let raylib move the camera
raylib-48-texture-mode         draw into a render texture
raylib-49-pingpong             swap the ping-pong textures
raylib-50-same-texture         don't read the texture you write
raylib-51-float-target         store state in float texels
glsl-01-solid-color            paint one color
glsl-02-gradient               fade across the window
glsl-03-circle                 draw a circle
glsl-04-time                   animate with time
glsl-05-vec4                   fix a vector size
glsl-06-mix                    blend two computed colors
glsl-08-swizzle                reorder components
glsl-09-step                   cut without if
glsl-10-smoothstep             soften an edge
glsl-11-fract                  repeat a pattern
glsl-12-texture                sample a texture
glsl-13-grayscale              turn a picture gray
glsl-14-es-precision           WebGL 1: set a precision
glsl-15-es-fragcolor           WebGL 1: write gl_FragColor
glsl-16-es-varying             WebGL 1: receive a varying
glsl-17-es-texture2d           WebGL 1: sample with texture2D
glsl-18-es-float               WebGL 1: write floats as floats
glsl-19-es-mod                 WebGL 1: no % operator
glsl-20-discard                drop pixels with discard
glsl-21-array                  index an array
glsl-22-bits                   use integer bit operations
glsl-23-texelfetch             read exact texels
glsl-24-es-array               WebGL 1: fill an array
glsl-25-es-round               WebGL 1: no round()
glsl-26-es-derivatives         WebGL 1: enable derivatives
glsl-27-uv-color               see the UVs as colors
glsl-28-uv-scroll              scroll a texture
glsl-29-pixelate               pixelate
glsl-30-sphere-uv              wrap a picture on a sphere
glsl-31-vertex-position        place vertices with mvp
glsl-32-vertex-varying         pass a value to the fragment shader
glsl-33-vertex-move            move a shape in the vertex shader
glsl-34-vertex-wave            wave a mesh
glsl-35-vertex-rotate          rotate with a mat2
glsl-36-es-vertex              WebGL 1: write a vertex shader
glsl-37-neighbour              read a neighbour texel
glsl-38-life                   step the game of life
glsl-39-heat                   diffuse heat
glsl-40-particles              keep particles in a texture
glsl-41-front-facing           color the back of a face
glsl-42-vertex-id              number the vertices
glsl-43-instance-id            spread instances apart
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
}
```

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
