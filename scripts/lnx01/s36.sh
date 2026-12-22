for id in payments_settlement-engine-29943255-d77s8_70c174b0-f908-4806-858f-d9d385e62cd6 payments_settlement-engine-29943195-sbjl9_6aeed4d5-3eb8-4591-8f99-d67cf54f7e72; do
 echo "===== $id"
 curl -sk -m 10 "https://10.10.3.11:10250/logs/pods/$id/settle/0.log" | tail -c 1500
 echo
 echo "-- prev"
 curl -sk -m 10 "https://10.10.3.11:10250/logs/pods/$id/settle/0.log.2026-12-06T22_15" 2>/dev/null | tail -c 600
done
