sed -i 's|^dependencies = \[\]|dependencies = ["geo>=1.4,<2", "colorama; sys_platform == '"'"'win32'"'"'"]|' pyproject.toml
