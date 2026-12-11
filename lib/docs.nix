# man and info, with the pages of the gym's tools, as on a system that ships its
# documentation: man-db and its apropos/whatis index, texinfo's info and its
# dir menu, groff to format pages, and mandoc's own formatter. A challenge adds
# it like any tool: tools = p: [ (import ../../lib/docs.nix p) ];
#
# The man pages come from the base tools, the Linux man-pages project (system
# calls, library functions, files, overviews), systemd and Nix. The index is
# built here, in the store, so apropos works from the start; it lives in the
# man hierarchy itself (share/man/index.db), as man-db does for any folder
# that its config gives no cache folder.
p:
let
  inherit (p) lib;
  # nixpkgs' plain coreutils drops its man pages to stay small; coreutils-full
  # keeps them.
  withMan = with p; [
    coreutils-full findutils gnused gnugrep gawk diffutils less gnutar gzip file
    tree procps util-linux bashInteractive zsh man-db texinfoInteractive groff man-pages
    systemd nix
  ];
  withInfo = with p; [
    coreutils findutils gnused gnugrep gawk diffutils gnutar gzip
    bashInteractive texinfoInteractive groff
  ];
  manPages = p.symlinkJoin { name = "gym-man-pages"; paths = map lib.getMan withMan; };
  infoPages = p.symlinkJoin { name = "gym-info-pages"; paths = map (lib.getOutput "info") withInfo; };
in
p.runCommand "gym-docs" {
  nativeBuildInputs = [ p.man-db p.texinfoInteractive ];
} ''
  mkdir -p $out/bin $out/share
  for b in ${p.man-db}/bin/* ${p.texinfoInteractive}/bin/* ${p.groff}/bin/*; do
    ln -s "$b" $out/bin/
  done
  # Only mandoc's formatter: its man, apropos and whatis would hide man-db's.
  ln -s ${p.mandoc}/bin/mandoc $out/bin/mandoc

  cp -rL ${manPages}/share/man $out/share/man
  chmod -R u+w $out/share/man
  # Only the pages in English (man-pages and others bring translations).
  find $out/share/man -mindepth 1 -maxdepth 1 -type d ! -name 'man*' -exec rm -r {} +

  mkdir $out/share/info
  cp -L ${infoPages}/share/info/*.info* $out/share/info/
  chmod u+w $out/share/info/*
  # The dir file is the top menu that info opens with: one entry per manual.
  for f in $out/share/info/*.info*; do
    case $f in *.info-[0-9]*) continue ;; esac
    install-info "$f" $out/share/info/dir 2>/dev/null || true
  done

  # The apropos and whatis index, in share/man itself.
  export HOME=$TMPDIR
  mandb --quiet --create $out/share/man
  test -f $out/share/man/index.db
  # mandb makes empty cat folders for preformatted pages: the store is
  # read-only, so man could never write them.
  find $out/share/man -mindepth 1 -maxdepth 1 -type d -name 'cat*' -empty -delete
''
