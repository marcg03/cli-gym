skopeo inspect --config docker-archive:/srv/images/gym-app.tar | jq -r .created > out.txt
