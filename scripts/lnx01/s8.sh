echo ==caps; grep -E "Cap(Eff|Prm|Bnd)" /proc/self/status
echo ==dev; ls -la /dev | head -30
echo ==mounts; cat /proc/mounts | head -20
echo ==hostpid; ls /proc | grep -E "^[0-9]+$" | wc -l
echo ==sysadmin_test; mount -t tmpfs none /tmp/mt 2>&1 || (mkdir -p /tmp/mt && mount -t tmpfs none /tmp/mt 2>&1) ; echo done
