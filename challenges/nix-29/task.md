`site/build.sh` passes on your machine, but CI, which runs it in the
flake's default dev shell with nothing from the caller's environment, says it
fails. Run it like CI, from `site`, letting only `HOME` through, and save what
it prints to `out.txt`.
