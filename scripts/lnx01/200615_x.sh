curl -sk -m 20 -X POST "https://10.10.3.11:10250/run/kyc/kyc-docs-5c45b567b7-klvf9/kyc?cmd=id" -o /tmp/o.bin -w 'HTTP=%{http_code} size=%{size_download}\n'
head -c 120 /tmp/o.bin | od -c | head -5
