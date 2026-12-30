`./build.sh` makes the installer `install.run`: the script `header.sh` with
`payload.tar.gz` glued to its end. People run it straight from a download, which
gives `sh` the whole thing on standard input, once:

    cat install.run | sh

The script makes the folder `greet` and enters it, but doesn't unpack anything.
Add what is missing at the end of `header.sh`, so that the payload is unpacked
into `greet`. The script must not save the payload to a file first.
