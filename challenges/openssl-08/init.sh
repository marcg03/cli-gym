printf 'vault code 7731\n' | openssl enc -aes-256-cbc -pbkdf2 -pass pass:orchid -out secret.enc
