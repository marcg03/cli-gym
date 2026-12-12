# Answer: Write lines straight from the shell

```sh
cat > config.txt <<'EOF'
host=localhost
port=8080
debug=false
EOF
```

- `<<WORD` feeds the lines that follow, up to a line holding only `WORD`, to the
  command's standard input. That's a here-document.
- Quoting the word (`'EOF'`) keeps `$` and backticks as plain text. Unquoted,
  the shell expands variables inside.
- It's the classic way for a script to write a whole file.

**Remember:** `cat > file <<'EOF'` ... `EOF` writes a file.
