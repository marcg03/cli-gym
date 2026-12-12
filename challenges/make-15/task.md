`make` rebuilds `build/app` every time, because it depends on the folder `build`,
which changes whenever a file inside it does. Keep the folder created first, but
as an order-only prerequisite.
