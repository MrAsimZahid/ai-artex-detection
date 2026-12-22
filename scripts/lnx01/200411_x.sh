curl -sk -m 10 https://10.10.3.11:10250/healthz -w ' HTTP=%{http_code}\n'
