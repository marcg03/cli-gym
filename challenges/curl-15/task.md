`fetch.sh` downloads the price list for a nightly job. When the server answers
404 it still exits 0 and saves the error page as `prices.txt`. Fix it, keeping
curl, so that on an HTTP error it exits non-zero and leaves no `prices.txt`.
