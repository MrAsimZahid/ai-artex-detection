#!/bin/sh
set -e
D=/tmp/artx
rm -rf $D /tmp/a.tgz /tmp/a.b64 /tmp/a.part*
mkdir -p $D
psql -d mizanpay -Atc "select tablename from pg_tables where tablename like 'artx%' order by 1" > /tmp/tbls.txt
while read t; do
  psql -d mizanpay -Atc "select line from \"$t\"" > "$D/$t.txt" 2>/dev/null
  printf '%s\t' "$t" >> $D/_columns.tsv
  psql -d mizanpay -Atc "select column_name||':'||data_type from information_schema.columns where table_name='$t' order by ordinal_position" | tr '\n' ',' >> $D/_columns.tsv
  printf '\n' >> $D/_columns.tsv
done < /tmp/tbls.txt
tar czf /tmp/a.tgz -C /tmp/artx .
base64 -w0 /tmp/a.tgz > /tmp/a.b64
split -b 18000 /tmp/a.b64 /tmp/a.part.
wc -c /tmp/a.tgz /tmp/a.b64
ls /tmp/a.part.* | wc -l
