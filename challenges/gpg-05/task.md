`gpg --batch -e -r alin@example.org calendar.txt` fails. You checked the
fingerprint with Alin in person: 03A00A327289CC4400F00B6019D4635ADC810F0F. Make your keyring trust that key
with a local signature, then encrypt `calendar.txt` for Alin into `calendar.txt.gpg`.
