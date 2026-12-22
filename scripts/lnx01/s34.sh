curl -sk -m 8 -o /tmp/v1 -w "%{http_code} " https://10.10.3.11:6443/version; head -c 120 /tmp/v1; echo; curl -sk -m 8 -o /dev/null -w "%{http_code}
" https://10.10.3.11:6443/api
