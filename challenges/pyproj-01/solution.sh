sed -i 's|^version = "1.0"$|&\n\n[project.scripts]\ngreet = "greet:main"|' pyproject.toml
