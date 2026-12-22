import http.server,os,sys
D='/tmp/exfil'; os.makedirs(D,exist_ok=True)
class H(http.server.BaseHTTPRequestHandler):
    def log_message(self,*a): pass
    def do_POST(self):
        n=int(self.headers.get('Content-Length',0)); p=self.path.strip('/').replace('..','')
        f=os.path.join(D,p); os.makedirs(os.path.dirname(f) or D,exist_ok=True)
        open(f,'wb').write(self.rfile.read(n)); self.send_response(200); self.end_headers(); self.wfile.write(b'ok %d'%n)
    def do_GET(self):
        f=os.path.join(D,self.path.strip('/'))
        if os.path.isfile(f):
            b=open(f,'rb').read(); self.send_response(200); self.send_header('Content-Length',str(len(b))); self.end_headers(); self.wfile.write(b)
        else: self.send_response(404); self.end_headers()
http.server.ThreadingHTTPServer(('0.0.0.0',int(sys.argv[1])),H).serve_forever()
