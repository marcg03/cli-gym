# curl

## output
Where does curl put what it downloads?
---
On stdout, unless told otherwise: `-o FILE` names the file, `-O` takes the
name from the URL, `--output-dir DIR` picks the folder, `--create-dirs`
makes missing folders for `-o`. `-o /dev/null` throws the body away (for
`-w` or `-I` style checks).

## quiet
What do `-s`, `-S` and `--no-progress-meter` do?
---
- `-s` (`--silent`): no progress meter and no error messages.
- `-S` (`--show-error`): with `-s`, still print errors.
- `--no-progress-meter`: only drop the meter, keep everything else.
The progress meter appears when output goes to a file or pipe, on stderr.

## script-set (react)
What does the `-fsSL` you see in install scripts mean?
---
`-f` fail with exit 22 on HTTP errors (no error page saved), `-s` silent,
`-S` but show errors, `-L` follow redirects. Without `-f`, a 404 page would
be piped into `sh` and curl would exit 0.

## exit-codes (medium)
Which curl exit codes come up most?
---
0 transfer done (any HTTP status, without `-f`), 6 couldn't resolve host,
7 couldn't connect, 22 HTTP error with `-f`, 28 timeout, 35 TLS handshake
failed, 60 certificate not trusted, 56 connection broke while receiving.

## headers-view
How do you see response headers with curl?
---
- `-I` (`--head`): HEAD request, headers only.
- `-i` (`--include`): GET, headers printed before the body.
- `-D FILE` (`--dump-header`): save the headers of any request (`-D -` to
  stdout).
- `-v`: everything, request and response headers too (`>` sent, `<` received).

## headers-send
How do you set request headers with curl?
---
`-H 'Name: value'` (repeatable). `-H 'Name:'` removes one curl would send,
`-H @file` reads them from a file. Shortcuts: `-A` User-Agent, `-e` Referer,
`-b` Cookie, `-u` Basic auth, `--oauth2-bearer TOKEN` for `Authorization:
Bearer`.

## methods
How does curl choose the request method?
---
GET by default; `-d`/`-F`/`--json` make it POST, `-I` HEAD, `-T FILE` PUT.
`-X METHOD` replaces the method word only (`-X DELETE`, `-X PATCH -d ...`);
it doesn't add a body and sticks across `-L` redirects.

## data-flags
`-d` vs `--data-binary` vs `--data-urlencode` vs `--json`?
---
- `-d 'a=1&b=2'`: POST body as form (`application/x-www-form-urlencoded`);
  `-d @file` reads a file but strips its newlines.
- `--data-binary @file`: the file exactly as it is.
- `--data-urlencode 'q=a b&c'`: URL-encodes the value for you.
- `--json '{...}'`: body plus JSON Content-Type and Accept (7.82+).
Several `-d` are joined with `&`; `-G` moves them all into the URL query.

## form-upload
What does `curl -F` send?
---
`multipart/form-data`, like an HTML form with a file input: `-F
file=@report.pdf` uploads a file, `-F name=ana` a text field, `-F
'file=@x.bin;type=application/octet-stream;filename=y.bin'` sets type and
name. It makes the request a POST.

## auth
Which curl options handle logins?
---
- `-u user:pass` HTTP auth (Basic by default; `--digest`, `--negotiate`,
  `--ntlm`, `--anyauth`). `-u user` prompts for the password.
- `--netrc` / `--netrc-file FILE`: credentials from a netrc file.
- `--oauth2-bearer TOKEN`, or `-H 'Authorization: Bearer ...'`.
- Cookies for sessions: `-c jar` and `-b jar`.

## cookies
How does curl handle cookies?
---
It ignores them unless asked. `-b 'k=v'` sends a cookie, `-b FILE` loads a
cookie file (and turns the cookie engine on), `-c FILE` writes all cookies to
FILE when it exits. `-b jar -c jar` keeps a session across calls. `-j`
starts a new session (drops session cookies).

## redirects (react)
`curl URL` prints `Moved Permanently` or nothing. Why?
---
The server answered with a redirect (301, 302, 307, 308) and curl doesn't
follow it unless you pass `-L`. `--max-redirs N` limits hops. Credentials
from `-u` aren't sent to other hosts on redirect unless
`--location-trusted`.

## write-out (medium)
What can `curl -w` print?
---
Variables after the transfer: `%{http_code}`, `%{url_effective}`,
`%{redirect_url}`, `%{content_type}`, `%{size_download}`,
`%{time_namelookup}`, `%{time_connect}`, `%{time_starttransfer}` (time to
first byte), `%{time_total}`, `%{remote_ip}`, `%{json}` (all as JSON).
`-w @file` reads the format from a file.

## timeouts
How do you keep curl from hanging, or retry?
---
- `--connect-timeout 5`: give up connecting after 5 s.
- `-m 30` (`--max-time`): whole transfer limit (exit 28).
- `--retry 5` retries timeouts and HTTP 408, 429, 500, 502-504; `--retry-delay`,
  `--retry-max-time`, `--retry-all-errors`, `--retry-connrefused`.
- `-Y`/`-y`: abort when slower than a speed for some time.

## range-resume
How do you download part of a file, or resume one?
---
- `-r 0-511` first 512 bytes, `-r -500` last 500, `-r 1000-` from byte 1000.
- `-C -` resumes from the size of the `-o` file; `-C 5000` from offset 5000.
Both need a server that answers ranges (`Accept-Ranges: bytes`, status 206).

## resolve (medium)
How do you point curl at a server without changing DNS or /etc/hosts?
---
`--resolve host:443:10.0.0.5` uses that address for host:port while
keeping the name in Host, SNI and the certificate check. `--connect-to
host:443:other:443` sends it to another name. `-H 'Host: x'` with an IP
works for plain HTTP only.

## tls (react)
`curl: (60) SSL certificate problem: unable to get local issuer`. What now?
---
curl doesn't trust the server's certificate chain: a self-signed or private
CA, or a missing intermediate on the server. Give the CA with `--cacert
ca.pem` (or `--capath`). `-k` (`--insecure`) skips the check: for a quick
test only, never in scripts.

## tls-options (hard)
Which curl options deal with TLS details?
---
`--cacert`, `--capath`, `-k`; client certificates `--cert c.pem --key
k.pem`; versions `--tlsv1.2` (minimum) and `--tls-max 1.2`; `--pinnedpubkey
sha256//...`; `-v` shows the handshake and certificate. `--http1.1`,
`--http2`, `--http3` pick the protocol.

## proxy
How do you use a proxy with curl?
---
`-x http://proxy:3128` (or `socks5h://host:1080`, where `h` resolves names
through the proxy). It also reads `http_proxy`, `https_proxy`, `all_proxy`
and `no_proxy` from the environment (`http_proxy` only in lower case, a
guard against the httpoxy attack). `--noproxy '*'` bypasses them.

## compressed
Why does `--compressed` matter?
---
curl doesn't ask for compression by default. `--compressed` sends
`Accept-Encoding` with what it supports (deflate, gzip, br, zstd) and
decompresses the reply. A hand-set `-H 'Accept-Encoding: gzip'` gets
compressed bytes that curl leaves compressed.

## debug
How do you see exactly what curl sends and receives?
---
`-v` (verbose: connection, TLS, headers; `*` info, `>` sent, `<` received),
`--trace-ascii FILE` (everything incl. bodies; `-` for stdout), `--trace`
(with hex). `--trace-time` adds timestamps. All of it goes to stderr, apart
from the trace file.

## url-tricks (medium)
What do curl's URL globs do?
---
`curl -O 'https://x/img[01-10].png'` fetches ten files, `{a,b,c}` lists
alternatives, `[a-z]` and `[0-100:10]` (step) work too; with `-o
'file_#1.png'` the `#1` is the matched part. Quote the URL so your shell
doesn't touch `[]{}`; `-g` turns globbing off.

## many-urls (medium)
How do you fetch many URLs in one curl run?
---
List them (`curl -O url1 -O url2`), or a glob. `-Z` (`--parallel`) runs
them at once (`--parallel-max 10`). One run reuses connections to the same
host, which is faster than a curl per URL. `--fail-early` stops at the
first failure.

## config-file (hard)
What are `~/.curlrc` and `-K`?
---
Options written one per line (`silent`, `location`, `user-agent = "x"`),
read on every run from `~/.curlrc` (`-q` first skips it), or from any file
with `-K FILE` (`-K -` reads stdin, which keeps secrets out of `ps`).

## upload-put
How do you upload a file with PUT?
---
`curl -T file.txt https://host/dir/` PUTs it (name appended to a URL ending
in `/`). `-T -` reads stdin. For FTP and SFTP URLs `-T` uploads too. A form
upload is `-F` instead.
