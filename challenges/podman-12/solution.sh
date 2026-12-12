podman image inspect --format '{{json .Config.Cmd}}' gym-app:1 > out.txt
