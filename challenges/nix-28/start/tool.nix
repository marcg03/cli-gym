derivation {
  name = "report-tool-1.4";
  system = builtins.currentSystem;
  builder = "/bin/busybox";
  args = [ "sh" "-c" ''
    b=/bin/busybox
    $b mkdir -p $out/bin $out/share/report-tool/templates $out/lib
    printf '#!/bin/sh\necho report\n' > $out/bin/report-tool
    $b chmod +x $out/bin/report-tool
    echo weekly > $out/share/report-tool/templates/weekly.tmpl
    echo monthly > $out/share/report-tool/templates/monthly.tmpl
    echo quarterly > $out/share/report-tool/templates/quarterly.tmpl
    $b ln -s ../share/report-tool $out/lib/report-tool
  '' ];
}
