`ssh -G prod` says the user is root, although `.ssh/config` says `deploy`
for prod. Fix the config so prod uses deploy while every other host keeps
root and the other settings.
