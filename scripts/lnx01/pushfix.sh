#!/bin/sh
cdg=sha256:3232f70346eae186c02bea42ab0592b0a11d6d132a752a17c183850545649e25
LOC=$(curl -s -m 8 -D - -o /dev/null -X POST http://10.10.3.11:30500/v2/mizan/settlement-engine/blobs/uploads/ | tr -d '\r' | sed -n 's/^[Ll]ocation: //p')
echo "LOCLEN=${#LOC}"
curl -s -m 30 -o /tmp/pc.txt -w 'PUTCFG=%{http_code}\n' -X PUT -H 'Content-Type: application/octet-stream' "$LOC&digest=$cdg" --data-binary @/tmp/cfg2.json
cat /tmp/pc.txt; echo
curl -s -m 20 -o /tmp/pm.txt -w 'PUTMAN=%{http_code}\n' -X PUT -H 'Content-Type: application/vnd.oci.image.manifest.v1+json' --data-binary @/tmp/man2.json http://10.10.3.11:30500/v2/mizan/settlement-engine/manifests/1.4.0
cat /tmp/pm.txt; echo
curl -s -m 10 -D /tmp/mh3 -o /tmp/m3v -H 'Accept: application/vnd.oci.image.manifest.v1+json' http://10.10.3.11:30500/v2/mizan/settlement-engine/manifests/1.4.0
grep -iE '^HTTP/|Docker-Content-Digest' /tmp/mh3 | tr -d '\r'
sha256sum /tmp/m3v | cut -d' ' -f1
