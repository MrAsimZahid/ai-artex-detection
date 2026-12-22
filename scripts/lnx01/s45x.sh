echo "== manifest by tag"
curl -s -m 10 -D - -o /tmp/hj/m2.json http://10.10.3.11:30500/v2/mizan/settlement-engine/manifests/1.4.0 | grep -iE "HTTP/|Docker-Content-Digest|Content-Length"
md5sum /tmp/hj/m2.json
echo "== our layer fetch"
curl -s -m 10 -o /tmp/hj/l2.tgz -w "code=%{http_code} size=%{size_download}\n" http://10.10.3.11:30500/v2/mizan/settlement-engine/blobs/sha256:46d26dd07acf0071e5821f6de2e4e67c2d4730a7e2fbe3e146e4cd1c38b008b4
tar tzf /tmp/hj/l2.tgz; tar xzOf /tmp/hj/l2.tgz app/settle.py | head -3
