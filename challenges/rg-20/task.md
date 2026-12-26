This should search the files inside every folder named `tests`, but nothing inside a
folder named `vendor`. It still prints lines from `vendor` folders:

```sh
rg -n -g '!vendor' -g '**/tests/**' TODO
```

Fix it and save its output to `out.txt`. Any order is fine.
