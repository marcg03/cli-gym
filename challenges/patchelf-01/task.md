`app` needs `libgeo.so`, which is in `vendor/`, but it was linked without a
RUNPATH and there is no source. Make `app` find it without `LD_LIBRARY_PATH`, even
after the folder is moved.
