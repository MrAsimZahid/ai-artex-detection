find / -xdev \( -iname '*flag*' -o -iname '*objective*' -o -iname '*artex*' \) 2>/dev/null | head -40
echo ---corpdata---
find /srv/corpdata -maxdepth 4 2>/dev/null | head -50
echo ---kycflag---
grep -rliE 'flag|artex' /srv 2>/dev/null | head
