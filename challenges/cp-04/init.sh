chmod 750 site/run.sh
chmod 600 site/data.txt
touch -d 2025-05-05 site/run.sh site/data.txt
ln -s data.txt site/current
