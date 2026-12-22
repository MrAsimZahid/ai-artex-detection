#!/bin/sh
chmod 755 /tmp/hj/app
chmod 644 /tmp/hj/app/settle.py
cd /tmp/hj
tar czf /tmp/hj/layer3.tgz app
tar tvzf /tmp/hj/layer3.tgz
D3=$(sha256sum /tmp/hj/layer3.tgz | cut -d' ' -f1)
S3=$(wc -c </tmp/hj/layer3.tgz)
ID3=$(gzip -dc /tmp/hj/layer3.tgz | sha256sum | cut -d' ' -f1)
echo "D3=sha256:$D3 S3=$S3 ID3=sha256:$ID3"
