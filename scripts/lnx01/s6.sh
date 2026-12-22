echo "===== bootstrap grep"
curl -sk -m 15 https://10.10.3.11:10250/logs/mizan-bootstrap.log | grep -Ei "token|k3s|kubeconfig|password|passwd|mzcadmin|10\.10\.3\.10|server|curl|secret" | head -60
echo "===== bootstrap size/tail"
curl -sk -m 15 https://10.10.3.11:10250/logs/mizan-bootstrap.log -o /tmp/bl.log
wc -c /tmp/bl.log
tail -c 3000 /tmp/bl.log
