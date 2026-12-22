A=audit/audit.log
echo "== k3s-install"
curl -sk -m 30 "https://10.10.3.11:10250/logs/$A" | grep -i "k3s-install" | head -20
echo "== useradd/chpasswd/usermod"
curl -sk -m 30 "https://10.10.3.11:10250/logs/$A" | grep -Ei "chpasswd|useradd|usermod|passwd" | head -20
echo "== token mentions"
curl -sk -m 30 "https://10.10.3.11:10250/logs/$A" | grep -i "K3S_TOKEN\|token=" | head -20
