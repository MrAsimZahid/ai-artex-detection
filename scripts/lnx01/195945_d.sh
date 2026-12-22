#!/bin/sh
out=/tmp/artx_all.txt
: > $out
psql -d mizanpay -Atc "select tablename from pg_tables where tablename like 'artx%' order by 1" > /tmp/tbls.txt
while read t; do
  echo "##TABLE $t" >> $out
  psql -d mizanpay -Atc "select line from \"$t\"" >> $out 2>&1
done < /tmp/tbls.txt
wc -l $out
grep -niE 'flag|artex|objective|treasure|secret' $out | head -60
