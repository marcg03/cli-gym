mkdir -p ~/.ssh && printf 'Host bastion\n    HostName 203.0.113.4\n    User ops\n\nHost inner\n    HostName 10.1.0.9\n    ProxyJump bastion\n' >> ~/.ssh/config
