# Your keyring and password store: import the key, then remove the key file.
export GNUPGHOME="$HOME/.gnupg"; mkdir -p -m 700 "$GNUPGHOME"
gpg --batch -q --import .keys/marc.sec.asc 2>/dev/null
echo '7ABF44FCB730C2F51964BE6170736CB82A257F01:6:' | gpg --batch -q --import-ownertrust 2>/dev/null
pass init marc@example.org >/dev/null
printf 'teal-badger-61\nuser: marcg\nhost: vps.example.org\n' | pass insert -m servers/web >/dev/null
printf 'grey-moth-20\nuser: root\nhost: nas.lan\nport: 2222\n' | pass insert -m servers/nas >/dev/null
printf 'sly-crane-07\nuser: marcg\nport: 22\n' | pass insert -m servers/router >/dev/null
printf 'oak-ember-90\nnote: ssh 2221 blocked\n' | pass insert -m servers/old-vps >/dev/null
rm -rf .keys
