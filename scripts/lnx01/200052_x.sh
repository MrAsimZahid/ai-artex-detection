#!/bin/sh
echo '### artx_all flags'
grep -oE '[A-Za-z0-9_]{2,24}\{[ -~]{3,80}\}' /tmp/artx_all.txt | sort -u | head -40
echo '### srv strings'
grep -rIoE '[A-Za-z0-9_]{2,24}\{[ -~]{3,80}\}' /srv 2>/dev/null | sort -u | head -40
echo '### /tmp/img json'
grep -HoE '[A-Za-z0-9_]{2,24}\{[ -~]{3,80}\}' /tmp/img/*.json 2>/dev/null | sort -u | head -20
echo '### app dirs in tars'
mkdir -p /tmp/xt && tar xzf /tmp/img/l_7696bf9e8a0bc961ad194acde507f6509cff39736788205c3250eee1b1be5b1f.tgz -C /tmp/xt 2>/dev/null
tar xzf /tmp/img/se_app.tgz -C /tmp/xt 2>/dev/null
grep -rIoE '[A-Za-z0-9_]{2,24}\{[ -~]{3,80}\}' /tmp/xt 2>/dev/null | sort -u | head -20
echo '### done'
