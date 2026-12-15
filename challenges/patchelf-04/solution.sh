patchelf --add-needed libaudit.so report
patchelf --set-rpath '$ORIGIN/lib' report
