`src/echo.c` compiles with plain gcc, but `nix-build` fails with
`format not a string literal and no format arguments [-Werror=format-security]`.
Make it build without editing the C file.

