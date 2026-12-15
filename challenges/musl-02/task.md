Someone tried to make `sizer` run with musl by changing its loader. Now
`./sizer 21` fails with `Error relocating ./sizer: __isoc23_strtol: symbol not
found`. Make `./sizer 21` work again; it prints `42`.
