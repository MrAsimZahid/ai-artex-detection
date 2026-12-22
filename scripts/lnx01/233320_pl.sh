#!/bin/sh
curl -sk -m 10 -H "Authorization: Bearer $(cat /tmp/tok252.txt)" https://10.10.3.10:6443/api/v1/namespaces/payments/pods/pentest-hijack-check -o /tmp/podst.json
echo "code/wc: $(wc -c </tmp/podst.json)"
grep -o '"phase":"[A-Za-z]*"' /tmp/podst.json | head -2
grep -o '"containerStatuses":\[{[^}]*}' /tmp/podst.json | head -c 700
echo
grep -o '"message":"[^"]*"' /tmp/podst.json | head -3
