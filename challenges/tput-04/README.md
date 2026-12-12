# Answer: Print in bold with tput

```sh
echo "$(tput bold)Warning:$(tput sgr0) disk almost full"
```

- `bold`, `dim`, `smul` (underline on), `rev` (reverse video) turn attributes
  on; `sgr0` turns them all off.

**Remember:** `tput bold`, `tput sgr0`.
