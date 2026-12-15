`depot` is a stripped C++ program; it crashed and left `core`. `build/depot` is
an unstripped copy of the same build, but has no debug info. Save the full name
of the function it crashed in, demangled and without its parameter list (like
`ns::Class::method`), to `out.txt`.
