The server's web page listens only on its own `127.0.0.1:9000`. Open a background
ssh tunnel (no remote shell) to `ops@localhost` so that `http://localhost:8080`
on your side reaches it.
