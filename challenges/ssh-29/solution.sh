cat >> .ssh/config <<'EOF'

Host git.gym
    IdentityFile ~/.ssh/id_git
    IdentitiesOnly yes
EOF
