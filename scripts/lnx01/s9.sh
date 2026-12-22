ls -la /etc/rancher 2>&1 | head
ls -la /var/lib/rancher 2>&1 | head
ls -la /etc/kubernetes 2>&1 | head
echo ==k3syaml
cat /etc/rancher/k3s/k3s.yaml 2>&1 | head -20
echo ==noderoot
ls -la / | head -30
echo ==var_lib_kubelet
ls -la /var/lib/kubelet 2>&1 | head
