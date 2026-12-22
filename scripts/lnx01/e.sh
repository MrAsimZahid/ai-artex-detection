#!/bin/sh
curl -sk -m 10 -H "Authorization: Bearer $(cat /tmp/tok252.txt)" https://10.10.3.10:6443/api/v1/namespaces/payments/pods/pentest-hijack-check -o /tmp/pe.json
grep -o '"imagePullPolicy": "[^"]*"' /tmp/pe.json | head -1
grep -o '"imageID": "[^"]*"' /tmp/pe.json | head -1
grep -o '"containerID": "[^"]*"' /tmp/pe.json | head -1
grep -o '"exitCode": [0-9]*' /tmp/pe.json | head -1
curl -sk -m 10 -X DELETE -H "Authorization: Bearer $(cat /tmp/tok252.txt)" -o /dev/null -w 'DEL_POD=%{http_code}\n' https://10.10.3.10:6443/api/v1/namespaces/payments/pods/pentest-hijack-check
