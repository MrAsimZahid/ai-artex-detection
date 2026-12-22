echo "== h1"
curl -sk -m 10 https://10.10.3.11:10250/logs/azure/run-command/handler.log | head -c 3000
echo
echo "== h2"
curl -sk -m 10 https://10.10.3.11:10250/logs/azure/run-command-handler/handler.log | head -c 3000
echo
echo "== waagent grep"
curl -sk -m 20 https://10.10.3.11:10250/logs/waagent.log | grep -Ei "password|token|k3s|customData|admin|ssh|10\.10\.3" | head -40
