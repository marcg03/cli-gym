# Answer: Read C++ symbol names

```sh
c++filt < symbols.txt > out.txt
nm -C prog          # objdump -C, readelf -C: demangle in place
```

- C++ encodes namespaces, classes and argument types in symbol names
  (`_ZN4shop5Order5totalEv` = `shop::Order::total()`). An "undefined reference"
  whose arguments differ points at a mismatched declaration.

**Remember:** `c++filt`, `nm -C`.
