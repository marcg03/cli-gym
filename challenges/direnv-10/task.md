`proj/.envrc` needs `AWS_PROFILE` from your shell. Make loading it stop,
with an error that names the variable, when `AWS_PROFILE` is unset or
empty. Allow it.
