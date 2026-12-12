su - alice -c 'podman load -q -i /srv/images/gym-app.tar && podman run -d --name web gym-app:1 sleep 1000'
