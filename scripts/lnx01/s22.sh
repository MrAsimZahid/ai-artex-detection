for f in azure/run-command/handler.log azure/run-command-handler/handler.log; do
 echo "===== $f"
 curl -sk -m 30 "https://10.10.3.11:10250/logs/$f" | grep -Ei "token|k3s|mzcadmin|password|chpasswd|10\.10\.3\.10|curl|install\.sh|script|commandline|command\"|kubeconfig|secret" | head -80
done
