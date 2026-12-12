sed -i '1i strict_env\nenv_vars_required AWS_PROFILE' proj/.envrc
direnv allow proj
