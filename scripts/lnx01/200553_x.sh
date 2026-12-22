ls /srv; echo ---; ls /srv/kyc 2>/dev/null | head; find /srv/corpdata -type f -exec ls -la {} \; 2>/dev/null | head -30
