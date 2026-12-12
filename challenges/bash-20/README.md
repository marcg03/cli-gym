# Answer: Read options in a script

```sh
while getopts 'n:l' opt; do
  case $opt in
    n) name=$OPTARG ;;
    l) loud=yes ;;
  esac
done
```

- `getopts 'n:l' opt` reads one option per round into opt. A colon after a letter
  means it takes a value, found in `$OPTARG`.
- It handles `-l -n Ana`, `-n Ana -l` and `-ln Ana` alike.
- After the loop, `shift $((OPTIND - 1))` leaves only the other arguments.

**Remember:** `while getopts 'n:l' opt; do case $opt in ...`.
