id; hostname; echo ==cgroup; cat /proc/self/cgroup
echo ==app; ls /app 2>&1 | head -5; cat /app/kyc.py 2>&1 | head -3
echo ==srv; ls /srv 2>&1; ls /srv/kyc 2>&1 | head -3
echo ==mounts2; head -3 /proc/mounts
echo ==etc; ls /etc | wc -l
