cd app && uv python pin -q $(python3 -c 'import sys; print("%d.%d" % sys.version_info[:2])')
