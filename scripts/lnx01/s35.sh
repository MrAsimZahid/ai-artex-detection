echo "== pods dirs"
curl -sk -m 10 https://10.10.3.11:10250/logs/pods/ | sed 's/<[^>]*>/ /g' | tr -s ' ' ' ' | head -30
echo "== date"
date -u
