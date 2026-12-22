echo "===== logs root"
curl -sk -m 10 https://10.10.3.11:10250/logs/ | sed 's/<[^>]*>//g' | tr -s '\n' '\n' | head -80
echo "===== pods dir"
curl -sk -m 10 https://10.10.3.11:10250/logs/pods/ | head -c 1200
echo
echo "===== azure dir"
curl -sk -m 10 https://10.10.3.11:10250/logs/azure/ | sed 's/<[^>]*>//g' | head -40
