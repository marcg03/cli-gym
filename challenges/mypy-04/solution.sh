printf '\n[[tool.mypy.overrides]]\nmodule = ["geo", "geo.*"]\nignore_missing_imports = true\n' >> pyproject.toml
