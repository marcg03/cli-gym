const http = require('http');
// TODO: read the port from env
const port = 8080;
console.log('listening on', port);
http.createServer((req, res) => { console.log(req.url); res.end('ok'); }).listen(port);
