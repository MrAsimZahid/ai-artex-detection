#!/bin/sh
T=$(cat /tmp/tok252.txt)
curl -sk -m 10 -o /dev/null -w 'GET-ns-payments=%{http_code}\n' -H "Authorization: Bearer $T" https://10.10.3.10:6443/api/v1/namespaces/payments
curl -sk -m 10 -H "Authorization: Bearer $T" -H 'Content-Type: application/json' -d '{"apiVersion":"authorization.k8s.io/v1","kind":"SelfSubjectRulesReview","spec":{"namespace":"payments"}}' https://10.10.3.10:6443/apis/authorization.k8s.io/v1/selfsubjectrulesreviews
