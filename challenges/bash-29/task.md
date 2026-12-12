`fetch.sh` should print `fetch failed`, since the config it reads does not exist,
but it prints `got `. Fix the function so the failure is detected.
