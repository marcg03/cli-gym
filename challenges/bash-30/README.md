# Answer: Set a variable by its name

```sh
set_var() {
    local -n ref=$1      # ref is now another name for the variable $1
    ref=$2
}
```

- `declare -n` / `local -n` make a reference to a variable by name; works for
  arrays too. Older idiom: `printf -v "$1" '%s' "$2"`. Avoid `eval`.

**Remember:** `local -n ref=$1`.
