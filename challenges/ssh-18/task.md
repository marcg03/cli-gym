Start an ssh agent and add your key. Then log in to `ops@localhost` with agent
forwarding, and from there save the agent's key list (`ssh-add -l`) to
`/home/ops/keys.txt`.
