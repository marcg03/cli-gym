# Answer: Change the case of a field

```sh
awk '{$4 = toupper($4); print}' staff.txt > out.txt
```

- `toupper(s)` returns s in capitals, `tolower(s)` in small letters.
- A field can be assigned. awk then rebuilds the line with `OFS` between the fields.
- `;` separates statements inside an action.

**Remember:** `$4 = toupper($4)` changes one column in place.
