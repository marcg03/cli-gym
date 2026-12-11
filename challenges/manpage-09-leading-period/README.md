# Answer: A sentence vanishes from the page

```roff
\&.greetrc is read first.
```

- A line starting with `.` or `'` is a request or macro to roff; an unknown
  one is dropped without a word (mandoc -T lint reports it). `\&` is a
  zero-width character: put first, the line is text.

**Remember:** a text line starting with `.` needs `\&` first.
