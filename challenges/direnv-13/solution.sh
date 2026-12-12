mkdir -p ~/.config/direnv
printf '[global]\nload_dotenv = true\n' >> ~/.config/direnv/direnv.toml
direnv allow proj
