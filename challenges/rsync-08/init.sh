rsync -a site/ snap1/
echo '<p>new home</p>' > site/index.html
touch -d 2030-01-01 site/index.html
