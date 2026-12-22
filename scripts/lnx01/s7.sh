curl -sk -m 20 https://10.10.3.11:10250/logs/syslog | grep -E "CMD|session opened for user (root|mzcadmin)" | tail -40
echo ==== authlog
curl -sk -m 20 https://10.10.3.11:10250/logs/auth.log | grep -Ei "sudo|Accepted|session opened|new user" | tail -30
