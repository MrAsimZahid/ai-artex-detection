for r in mizan/kyc-docs mizan/mizanpay-api mizan/settlement-engine; do echo "== $r"; curl -s -m 8 http://10.10.3.11:30500/v2/$r/tags/list; echo; done
