# Answer: Give an option a default

```nix
options.editor = lib.mkOption {
  type = lib.types.str;
  default = "hx";
};
```

- "The option `editor' was accessed but has no value defined": an option
  without `default` must be set by some module before anything reads it.
- Evaluation is lazy, so the error only shows up once something uses the value.
- Lists and attribute sets are the exception: with no definition they are
  simply `[ ]` and `{ }`.

**Remember:** no default + nobody sets it = "accessed but has no value defined".
