The project in `app/` links the library `tinyfx` from its nixpkgs. nixpkgs
changes the library's source before compiling it. Get the source as the compiler
sees it, with all of those changes, at the version `app` uses, and make
`tinyfx-src` a link to it (or a copy of it).
