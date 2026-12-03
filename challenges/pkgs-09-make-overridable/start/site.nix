{ name, port ? 8080 }: {
  inherit name port;
  url = "http://${name}:${toString port}";
}
