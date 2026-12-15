"""gym-httpd: a small web server on 127.0.0.1:8080 for the curl drills.

Its files live in /tmp/www, uploads land in /tmp/uploads, and every request is
logged to /tmp/httpd.log as `METHOD PATH header=value...` for the checks. Replies
carry no Date header, so the same request always gets the same bytes back.

  /               files from /tmp/www, with Range requests (206)
  /old/...        301 to /new/...
  /health         503 with a JSON body
  /api/items      GET needs X-Api-Key: k3y; DELETE /api/items/N removes item N
  /api/users      POST of a JSON body (Content-Type: application/json)
  /search?q=      echoes the decoded query
  /private        Basic auth, ana / s3cret
  /upload         POST multipart/form-data, saved to /tmp/uploads
  /login          POST user=ana&pass=s3cret sets the cookie session=7f3a9c
  /account        needs that cookie
  /news.txt       gzip-compressed when the client accepts gzip
  Host: blog.gym  any path gets the blog's page
"""
import gzip, json, os, re, sys
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import urlsplit, parse_qs

WWW, UPLOADS, LOG = "/tmp/www", "/tmp/uploads", "/tmp/httpd.log"
LOGGED = ("host", "x-api-key", "content-type", "authorization", "cookie", "range", "accept-encoding", "user-agent")
items = {1: "hammer", 2: "saw", 3: "drill", 4: "level"}


class Handler(BaseHTTPRequestHandler):
    server_version, sys_version, protocol_version = "gym-httpd", "", "HTTP/1.1"

    def log_message(self, *args):
        pass

    def send_response(self, code, message=None):
        # Like the standard one, minus the Date header.
        self.log_request(code)
        self.send_response_only(code, message)
        self.send_header("Server", self.server_version)

    def reply(self, code, body, ctype="text/plain; charset=utf-8", headers=()):
        if isinstance(body, str):
            body = body.encode()
        self.send_response(code)
        self.send_header("Content-Type", ctype)
        for k, v in headers:
            self.send_header(k, v)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(body)

    def json(self, code, obj, headers=()):
        self.reply(code, json.dumps(obj, indent=2) + "\n", "application/json", headers)

    def body(self):
        return self.rfile.read(int(self.headers.get("Content-Length") or 0))

    def log(self):
        h = " ".join(f"{k}={self.headers[k]}" for k in LOGGED if k in self.headers)
        with open(LOG, "a") as f:
            f.write(f"{self.command} {self.path} {h}\n")

    def handle_one(self):
        self.log()
        url = urlsplit(self.path)
        path, m = url.path, self.command
        if self.headers.get("Host", "").split(":")[0] == "blog.gym":
            return self.reply(200, "<h1>The gym blog</h1>\n", "text/html")
        if path.startswith("/old/"):
            return self.reply(301, "moved\n", headers=[("Location", "/new/" + path[5:])])
        if path == "/health":
            return self.json(503, {"status": "degraded", "db": "down"})
        if path.startswith("/api/items"):
            if self.headers.get("X-Api-Key") != "k3y":
                return self.json(401, {"error": "missing or wrong X-Api-Key"})
            n = path[len("/api/items/"):]
            if m == "DELETE" and n.isdigit():
                return self.json(200, {"deleted": items.pop(int(n), None)})
            if m in ("GET", "HEAD"):
                return self.json(200, [{"id": k, "name": v} for k, v in sorted(items.items())])
            return self.json(405, {"error": "method not allowed"})
        if path == "/api/users":
            if m != "POST":
                return self.json(405, {"error": "use POST"})
            if not self.headers.get("Content-Type", "").startswith("application/json"):
                return self.json(415, {"error": "send JSON (Content-Type: application/json)"})
            try:
                user = json.loads(self.body())
            except ValueError:
                return self.json(400, {"error": "invalid JSON"})
            return self.json(201, {"created": user, "id": 42})
        if path == "/search":
            q = parse_qs(url.query).get("q", [""])[0]
            return self.reply(200, f"results for: {q}\n")
        if path == "/private":
            # ana:s3cret
            if self.headers.get("Authorization") != "Basic YW5hOnMzY3JldA==":
                return self.reply(401, "login required\n", headers=[("WWW-Authenticate", 'Basic realm="gym"')])
            return self.reply(200, "the private notes of ana\n")
        if path == "/upload" and m == "POST":
            ctype = self.headers.get("Content-Type", "")
            b = re.search(r"boundary=(.+)", ctype)
            if not b:
                return self.reply(400, "send multipart/form-data\n")
            os.makedirs(UPLOADS, exist_ok=True)
            saved = []
            for part in self.body().split(b"--" + b[1].strip('"').encode()):
                head, _, data = part.partition(b"\r\n\r\n")
                name = re.search(rb'filename="([^"]+)"', head)
                if name:
                    fn = os.path.basename(name[1].decode())
                    with open(os.path.join(UPLOADS, fn), "wb") as f:
                        f.write(data[:-2] if data.endswith(b"\r\n") else data)
                    saved.append(fn)
            return self.reply(200 if saved else 400, f"saved: {' '.join(saved) or 'nothing'}\n")
        if path == "/login" and m == "POST":
            form = parse_qs(self.body().decode())
            if form.get("user") == ["ana"] and form.get("pass") == ["s3cret"]:
                return self.reply(200, "welcome ana\n", headers=[("Set-Cookie", "session=7f3a9c; Path=/; HttpOnly")])
            return self.reply(403, "wrong user or password\n")
        if path == "/account":
            if "session=7f3a9c" not in self.headers.get("Cookie", ""):
                return self.reply(401, "log in first\n")
            return self.reply(200, "account of ana: 3 open orders\n")
        if path == "/news.txt" and "gzip" in self.headers.get("Accept-Encoding", ""):
            with open(os.path.join(WWW, "news.txt"), "rb") as f:
                data = gzip.compress(f.read(), mtime=0)
            return self.reply(200, data, headers=[("Content-Encoding", "gzip")])
        return self.static(path)

    def static(self, path):
        fp = os.path.realpath(os.path.join(WWW, path.lstrip("/")))
        if os.path.isdir(fp):
            fp = os.path.join(fp, "index.html")
        if not fp.startswith(WWW + "/") or not os.path.isfile(fp):
            return self.reply(404, "<h1>404 Not Found</h1>\n", "text/html")
        with open(fp, "rb") as f:
            data = f.read()
        ctype = "text/html" if fp.endswith(".html") else "application/octet-stream" if fp.endswith((".iso", ".bin")) else "text/plain; charset=utf-8"
        r = re.fullmatch(r"bytes=(\d*)-(\d*)", self.headers.get("Range", ""))
        if r and (r[1] or r[2]):
            size = len(data)
            start, end = (int(r[1]), int(r[2] or size - 1)) if r[1] else (size - int(r[2]), size - 1)
            end = min(end, size - 1)
            if start >= size:
                return self.reply(416, "", headers=[("Content-Range", f"bytes */{size}")])
            return self.reply(206, data[start:end + 1], ctype, [("Content-Range", f"bytes {start}-{end}/{size}"), ("Accept-Ranges", "bytes")])
        return self.reply(200, data, ctype, [("Accept-Ranges", "bytes")])

    do_GET = do_HEAD = do_POST = do_PUT = do_DELETE = do_PATCH = handle_one


ThreadingHTTPServer.allow_reuse_address = True
ThreadingHTTPServer(("127.0.0.1", 8080), Handler).serve_forever()
