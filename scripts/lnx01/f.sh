#!/bin/sh
U=http://10.10.3.11:30500/v2/mizan/settlement-engine
curl -s -m 10 -D /tmp/fh -o /tmp/fm -H 'Accept: application/vnd.oci.image.manifest.v1+json' $U/manifests/1.4.0
tr -d '\r' </tmp/fh | grep -Ei '^HTTP/|Docker-Content-Digest'
sha256sum /tmp/fm | cut -d' ' -f1
grep -c 'b2ac\|fb50' /tmp/fm
