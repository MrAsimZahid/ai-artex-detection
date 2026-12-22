cd /tmp/artx
tar czf /tmp/n.tgz $(cat /tmp/new.txt | sed 's/$/.txt/')
base64 -w0 /tmp/n.tgz > /tmp/n.b64
rm -f /tmp/n.part.*
split -b 18000 /tmp/n.b64 /tmp/n.part.
wc -c /tmp/n.tgz; ls /tmp/n.part.* | wc -l
