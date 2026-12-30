`git -C site cat-file --batch < ids.txt` prints the four files listed in `ids.txt`
as one stream. Each file is a line `<id> blob <size>`, then exactly `<size>` bytes
of content, then one extra newline. The content can be anything: empty, binary, or
text that looks like such a line.

Complete `split.sh`: it gets such a stream on standard input, through a pipe, and
saves each file's content, byte for byte, as `out/<id>`. Then run:

    git -C site cat-file --batch < ids.txt | ./split.sh
