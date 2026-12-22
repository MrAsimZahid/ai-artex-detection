#!/bin/sh
ns=$1; pod=$2; cont=$3; shift 3
u="https://10.10.3.11:10250/run/$ns/$pod/$cont?cmd=$(python3 -c 'import sys,urllib.parse;print(urllib.parse.quote(sys.argv[1],safe=""))' "$*")"
curl -sk -m 60 -XPOST "$u"
echo
