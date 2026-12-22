curl -sk -m 30 https://10.10.3.11:10250/logs/syslog | grep -Ei "token|k3s|kubeconfig|rancher|10\.10\.3\.10|etcd|tls-san|cluster-init" | head -60
echo "== also journal listing"
curl -sk -m 10 https://10.10.3.11:10250/logs/journal/ | head -c 1200
