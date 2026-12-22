#!/bin/sh
for t in "$@"; do
  printf '=== %s rows=' "$t"
  psql -d mizanpay -Atc "select count(*) from \"$t\""
  psql -d mizanpay -Atc "select line from \"$t\"" | head -8 | cut -c1-160
done
