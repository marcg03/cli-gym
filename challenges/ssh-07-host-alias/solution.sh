mkdir -p ~/.ssh && printf 'Host build\n    HostName 10.0.7.5\n    Port 2200\n    User ci\n    IdentityFile ~/.ssh/id_ci\n' >> ~/.ssh/config
