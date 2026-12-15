`LD_LIBRARY_PATH=new ./app` should use the fixed `new/libver.so`, but `app`
keeps printing `old`. Without rebuilding `app` and without `LD_PRELOAD`, make
`LD_LIBRARY_PATH=new ./app` print `new`, while plain `./app` still works.
