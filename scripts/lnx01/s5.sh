for f in mizan-bootstrap.log mizan-elastic-agent.log; do
 echo "===== $f"
 curl -sk -m 10 "https://10.10.3.11:10250/logs/$f" | head -c 4000
 echo
done
echo "===== run-command dir"
curl -sk -m 10 https://10.10.3.11:10250/logs/azure/run-command/ | head -c 800
echo
echo "===== run-command-handler dir"
curl -sk -m 10 https://10.10.3.11:10250/logs/azure/run-command-handler/ | head -c 800
