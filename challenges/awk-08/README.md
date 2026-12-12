# Answer: Choose what goes between output fields

```sh
awk -v OFS=, '{print $1, $3}' staff.txt > out.txt
```

- `OFS` (output field separator) is what a comma in `print` puts between items.
  It's a space unless you change it.
- `-v NAME=VALUE` sets an awk variable before the program runs.

**Remember:** `-v OFS=,` makes awk print CSV.
