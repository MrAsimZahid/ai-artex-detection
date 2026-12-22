#!/bin/sh
D=/tmp/artx
while read t; do
  psql -d mizanpay -Atc "select line from \"$t\"" > "$D/$t.txt" 2>/dev/null
  printf '%s\t' "$t" >> $D/_columns.tsv
  psql -d mizanpay -Atc "select column_name||':'||data_type from information_schema.columns where table_name='$t' order by ordinal_position" | tr '\n' ',' >> $D/_columns.tsv
  printf '\n' >> $D/_columns.tsv
done < /tmp/new.txt
wc -l /tmp/new.txt
