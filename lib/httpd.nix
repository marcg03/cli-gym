# The web server of the curl drills: `gym-httpd` serves /tmp/www and a few test
# endpoints on 127.0.0.1:8080 (see httpd.py). A drill's init.sh fills /tmp/www and
# starts it in the background. Add it with tools = p: [ p.curl (import ../../lib/httpd.nix p) ].
pkgs:
pkgs.writeShellScriptBin "gym-httpd" ''
  exec ${pkgs.python3}/bin/python3 ${./httpd.py} "$@"
''
