# Answer: Give your editor the compile flags

```sh
cmake -S . -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
```

- The compilation database lists each file's exact compiler command, so
  clangd knows the include paths and defines. Link it to the project root
  (`ln -s build/compile_commands.json .`). For make projects, `bear -- make`.

**Remember:** `-DCMAKE_EXPORT_COMPILE_COMMANDS=ON`.
