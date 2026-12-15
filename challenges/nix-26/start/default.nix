let
  mk = name: attrs: cmd: derivation ({
    inherit name;
    system = builtins.currentSystem;
    builder = "/bin/busybox";
    args = [ "sh" "-c" cmd ];
  } // attrs);
  runtime = mk "report-runtime-3.0" { } "/bin/busybox mkdir -p $out/lib; /bin/busybox head -c 300000 /dev/zero > $out/lib/libreport.so";
in {
  inherit runtime;
  # Small itself, but needs the runtime.
  cli = mk "report-cli-3.0" { inherit runtime; } "/bin/busybox mkdir -p $out/bin; echo \"exec $runtime/lib/libreport.so\" > $out/bin/report; /bin/busybox head -c 20000 /dev/zero >> $out/bin/report";
  # Everything inside, needs nothing else.
  static = mk "report-static-3.0" { } "/bin/busybox mkdir -p $out/bin; /bin/busybox head -c 180000 /dev/zero > $out/bin/report";
}
