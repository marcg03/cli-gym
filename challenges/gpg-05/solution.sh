gpg --batch --yes --quick-lsign-key 03A00A327289CC4400F00B6019D4635ADC810F0F
gpg --batch -e -r alin@example.org -o calendar.txt.gpg calendar.txt
