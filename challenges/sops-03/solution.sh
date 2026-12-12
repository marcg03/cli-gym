sops -d --extract '["restic"]["password"]' secrets/passwords.yaml > restic-password.txt
