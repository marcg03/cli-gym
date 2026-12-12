mkdir -p .ssh && ssh-keygen -q -t ed25519 -N '' -f .ssh/id_gym && chmod 755 .ssh && chmod 644 .ssh/id_gym
