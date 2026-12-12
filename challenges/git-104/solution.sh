git branch cache $(git rev-list --all --reflog | while read h; do [ "$(git log -1 --format=%s $h)" = 'Try a cache' ] && echo $h && break; done)
