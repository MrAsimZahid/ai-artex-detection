#!/bin/sh
curl -sk -m 10 -H "Authorization: Bearer $(cat /tmp/tok252.txt)" https://10.10.3.10:6443/api/v1/namespaces/payments/pods/pentest-hijack-check -o /tmp/podst.json
grep -o '"uid": "[^"]*"' /tmp/podst.json | head -1
grep -o '"phase": "[^"]*"' /tmp/podst.json | head -1
