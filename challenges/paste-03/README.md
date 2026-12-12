# Answer: Join all lines into one

```sh
paste -sd+ nums.txt > out.txt
```

- `-s` joins all lines of a file into one. With `| bc` it adds them up.

**Remember:** `paste -sd+ file`.
