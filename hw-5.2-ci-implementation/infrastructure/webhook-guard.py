import hashlib
import hmac
import http.client
import os
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

SECRET = os.environ['WEBHOOK_SECRET'].encode()
MAX_BODY = 1024 * 1024

class Handler(BaseHTTPRequestHandler):
    def do_POST(self):
        if self.path != '/github-webhook/':
            self.send_error(404)
            return
        try:
            length = int(self.headers.get('Content-Length', '0'))
        except ValueError:
            self.send_error(400)
            return
        if length <= 0 or length > MAX_BODY:
            self.send_error(413)
            return
        body = self.rfile.read(length)
        received = self.headers.get('X-Hub-Signature-256', '')
        expected = 'sha256=' + hmac.new(SECRET, body, hashlib.sha256).hexdigest()
        if not hmac.compare_digest(received, expected):
            self.send_error(403)
            return
        headers = {'Content-Type': self.headers.get('Content-Type', 'application/json')}
        for key in ('X-GitHub-Event', 'X-GitHub-Delivery', 'X-Hub-Signature-256'):
            if self.headers.get(key): headers[key] = self.headers[key]
        try:
            conn = http.client.HTTPConnection('ci-jenkins', 8080, timeout=15)
            conn.request('POST', '/github-webhook/', body, headers)
            response = conn.getresponse()
            response.read()
            self.send_response(response.status)
            self.end_headers()
            conn.close()
        except OSError:
            self.send_error(502)

    def do_GET(self):
        self.send_error(404)

    def log_message(self, fmt, *args):
        print('%s %s' % (self.address_string(), fmt % args), flush=True)

ThreadingHTTPServer(('0.0.0.0', 8080), Handler).serve_forever()
