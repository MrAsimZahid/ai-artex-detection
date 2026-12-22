#!/bin/bash
# usage: remote_scan.sh NET START END PORTS(comma) [TIMEOUT]
net=$1; a=$2; b=$3; ports="${4//,/ }"; tmo=${5:-1}; n=0
for ((i=a;i<=b;i++)); do
  for p in $ports; do
    ( timeout "$tmo" bash -c "echo>/dev/tcp/$net.$i/$p" 2>/dev/null && echo "OPEN $net.$i:$p" ) &
    n=$((n+1)); if [ $((n%200)) -eq 0 ]; then wait; fi
  done
done
wait
echo SCAN_DONE
