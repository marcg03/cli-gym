{ name, port ? 8080, workers ? 2 }: "${name}:${toString port}x${toString workers}"
