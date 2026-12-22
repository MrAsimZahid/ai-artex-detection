#!/bin/sh
LD=sha256:ba890ce33ab6b0ee1a935dcb0de4e1d3db18357b738104118a0fe5fb2caebc28
CD=sha256:f76e3c3e0605f71798b7d14a5b34c36a6a887743d653dcb63a4f82a1383e35a5
U=http://10.10.3.11:30500/v2/mizan/settlement-engine
up() { LOC=$(curl -s -m 8 -D - -o /dev/null -X POST $U/blobs/uploads/ | tr -d '\r' | sed -n 's/^[Ll]ocation: //p'); curl -s -m 60 -o /tmp/p.out -w "PUT$1=%{http_code}\n" -X PUT -H 'Content-Type: application/octet-stream' "$LOC&digest=$2" --data-binary @"$3"; cat /tmp/p.out; echo; }
up LAYER $LD /tmp/hj/layer4.tgz
up CFG $CD /tmp/cfg4.json
curl -s -m 20 -o /tmp/m4r -w 'PUTMAN=%{http_code}\n' -X PUT -H 'Content-Type: application/vnd.oci.image.manifest.v1+json' --data-binary @/tmp/man4.json $U/manifests/1.4.0
cat /tmp/m4r; echo
curl -s -m 10 -D /tmp/mh5 -o /tmp/m5v -H 'Accept: application/vnd.oci.image.manifest.v1+json' $U/manifests/1.4.0
grep -iE '^HTTP/|Docker-Content-Digest' /tmp/mh5 | tr -d '\r'
sha256sum /tmp/m5v | cut -d' ' -f1
