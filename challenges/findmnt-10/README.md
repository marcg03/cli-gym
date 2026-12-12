# Answer: Get a mount as JSON

```sh
findmnt -J /scratch
findmnt -J /scratch | jq -r '.filesystems[0].options'
```

- `-J` gives `{"filesystems": [ ... ]}`, nested like the tree. With `jq` you
  read fields by name, and spaces in paths stop mattering.

**Remember:** `findmnt -J | jq`.
