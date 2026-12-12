# Answer: Keep the parent folder's variables

```sh
sed -i '1i source_up' proj/api/.envrc
direnv allow proj/api
```

- direnv loads only the nearest `.envrc`. `source_up` loads the next one
  up the tree (it must be allowed too); `source_up_if_exists` doesn't fail
  when there is none, and `source_env PATH` loads a given one.

**Remember:** `source_up`.
