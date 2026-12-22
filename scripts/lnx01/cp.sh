#!/bin/sh
curl -sk -m 15 -H "Authorization: Bearer $(cat /tmp/tok252.txt)" -H 'Content-Type: application/json' --data-binary @/tmp/pod.json -o /tmp/post.out -w 'POSTPOD=%{http_code}' https://10.10.3.10:6443/api/v1/namespaces/payments/pods
echo
head -c 600 /tmp/post.out
