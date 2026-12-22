curl -sk -m 30 https://10.10.3.11:10250/logs/syslog | grep -Ei "k3s-install|chpasswd|passwd|usermod|authorized_keys|12345" | head -40
