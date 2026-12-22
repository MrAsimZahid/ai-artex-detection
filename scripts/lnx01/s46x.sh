echo "== get with accept"
curl -s -m 10 -H "Accept: application/vnd.docker.distribution.manifest.v2+json" -D - -o /tmp/hj/m3.json http://10.10.3.11:30500/v2/mizan/settlement-engine/manifests/1.4.0 | grep -iE "HTTP/|Docker-Content-Digest"
echo BODY; head -c 300 /tmp/hj/m3.json; echo
