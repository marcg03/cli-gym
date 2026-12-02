# Answer: Make a program find its library

```sh
gcc -o app main.c -Llib -lgeo -Wl,-rpath,'$ORIGIN/lib'
readelf -d app | grep RUNPATH
```

- `-Wl,-rpath,DIR` stores a search folder in the program (RUNPATH).
  `$ORIGIN` means "the folder of the program", so the pair can move together.
  Quote it so the shell leaves `$ORIGIN` alone.

**Remember:** `-Wl,-rpath,'$ORIGIN/lib'`.
