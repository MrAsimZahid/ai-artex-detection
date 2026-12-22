#!/bin/sh
# usage: sh kx.sh <ns> <pod> <container> <cmdfile>
NS=$1; POD=$2; C=$3; F=$4
CMD=$(cat "$F")
curl -sk -m 90 -X POST -G "https://10.10.3.11:10250/run/$NS/$POD/$C" \
  --data-urlencode "cmd=/bin/sh" --data-urlencode "cmd=-c" --data-urlencode "cmd=$CMD"
