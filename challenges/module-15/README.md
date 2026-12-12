# Answer: A value of the wrong type

```nix
port = 8080;
```

- "A definition for option `xandikos.port' is not of type `16 bit unsigned
  integer; between 0 and 65535 (both inclusive)'": the error names the option,
  the expected type and the file with the bad definition.
- Nix never converts between strings and numbers: `"8080"` is a string.

**Remember:** "is not of type" = look at the value's quotes and brackets.
