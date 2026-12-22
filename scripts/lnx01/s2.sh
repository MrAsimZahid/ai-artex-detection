for f in cloud-init-output.log cloud-init.log auth.log syslog; do
  echo "===== $f"
  curl -sk -m 10 "https://10.10.3.11:10250/logs/$f" | head -c 2500
  echo
done
echo "===== containers/ listing"
curl -sk -m 8 https://10.10.3.11:10250/logs/containers/ | head -c 1500
echo "===== pods listing"
curl -sk -m 8 https://10.10.3.11:10250/logs/pods/ | head -c 1500
