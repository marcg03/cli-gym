`launch.sh` holds `deploy.lock` open as fd 7 and starts `./server` in the
background. The server inherits fd 7, so the lock stays held for as long as it
runs. Change `launch.sh` so that the server doesn't get fd 7.
