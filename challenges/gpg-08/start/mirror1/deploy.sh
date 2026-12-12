#!/bin/sh
echo "raylib site sync"
rsync -a site/ vps:/srv/raylib/
