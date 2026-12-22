#!/bin/sh
LD=sha256:b2ac629825779eaee8debb8fff8ce02672af91c482b2cfc3c15b16d151c76ffd
CD=sha256:a4752a39ff6c6856cea911f331c52fcddae14ef7785d1f8a74d2d24cfee806da
U=http://10.10.3.11:30500/v2/mizan/settlement-engine
up() { LOC=$(curl -s -m 8 -D - -o /dev/null -X POST $U/blobs/uploads/ | tr -d '\r' | sed -n 's/^[Ll]ocation: //p'); curl -s -m 60 -o /tmp/p.out -w "PUT$1=%{http_code}\n" -X PUT -H 'Content-Type: application/octet-stream' "$LOC&digest=$2" --data-binary @"$3"; cat /tmp/p.out; echo; }
up LAYER $LD /tmp/hj/layer3.tgz
up CFG $CD /tmp/cfg3.json
curl -s -m 20 -o /tmp/m3r -w 'PUTMAN=%{http_code}\n' -X PUT -H 'Content-Type: application/vnd.oci.image.manifest.v1+json' --data-binary @/tmp/man3.json $U/manifests/1.4.0
cat /tmp/m3r; echo
curl -s -m 10 -D /tmp/mh4 -o /tmp/m4v -H 'Accept: application/vnd.oci.image.manifest.v1+json' $U/manifests/1.4.0
grep -iE '^HTTP/|Docker-Content-Digest' /tmp/mh4 | tr -d '\r'
sha256sum /tmp/m4v | cut -d' ' -f1
