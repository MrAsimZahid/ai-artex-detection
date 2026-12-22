echo ==app; ls -ld /app /srv/kyc
echo ==home; ls -la /home; for d in /home/*; do echo "--$d"; ls -la "$d"; ls -la "$d/.ssh" 2>/dev/null; done
echo ==root; ls -la /root; cat /root/.ssh/authorized_keys 2>/dev/null
echo ==opt; ls -la /opt
echo ==varlib; ls /var/lib | head -40
echo ==k3sfind; ls -la /var/lib/rancher /opt/k3s /etc/k3s 2>&1 | head
