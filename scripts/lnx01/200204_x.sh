timeout 8 bash -c 'echo > /dev/tcp/10.43.106.207/5432' && echo TCP_OK || echo TCP_FAIL
which psql pg_dump; psql -d mizanpay -Atc "select count(*) from customers"
