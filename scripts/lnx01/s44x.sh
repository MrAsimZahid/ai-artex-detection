D=sha256:46d26dd07acf0071e5821f6de2e4e67c2d4730a7e2fbe3e146e4cd1c38b008b4
LOC=$(curl -s -m 8 -D - -o /dev/null -X POST http://10.10.3.11:30500/v2/mizan/settlement-engine/blobs/uploads/|grep -i Location:|tr -d "\r"|cut -d" " -f2)
echo "LEN=${#LOC}"
curl -s -m 30 -o /tmp/hj/pr.txt -w "PUTBLOB=%{http_code}\n" -X PUT -H "Content-Type: application/octet-stream" "$LOC&digest=$D" --data-binary @/tmp/hj/layer.tgz
cat /tmp/hj/pr.txt; echo
curl -s -m 20 -o /tmp/hj/mr.txt -w "PUTMAN=%{http_code}\n" -X PUT -H "Content-Type: application/vnd.docker.distribution.manifest.v2+json" --data-binary @/tmp/hj/man.json http://10.10.3.11:30500/v2/mizan/settlement-engine/manifests/1.4.0
cat /tmp/hj/mr.txt
