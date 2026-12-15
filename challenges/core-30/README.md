# Answer: Find the class of a crashing C++ method

```sh
gdb ./depot core       # then: bt   (frame 0 reads inventory::Shelf::take)
```

- C++ names are mangled in the binary (`_ZN9inventory5Shelf4takeEi`); gdb
  (userspace) demangles them from the symbol table: `inventory::Shelf::take
  (this=0x..., n=...)`. `this` is the object the method ran on: `p *this`.
- `set print demangle off` shows the raw names; `c++filt` demangles by hand.

**Remember:** gdb demangles C++ frames: `namespace::Class::method (this=...)`.
