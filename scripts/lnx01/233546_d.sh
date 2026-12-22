#!/bin/sh
curl -sk -m 10 -X DELETE -H "Authorization: Bearer $(cat /tmp/tok252.txt)" -o /dev/null -w 'DEL=%{http_code}\n' https://10.10.3.10:6443/api/v1/namespaces/payments/pods/pentest-hijack-check
sleep 3
sh /tmp/cp.sh | head -3
