#!/bin/sh
# incmd.sh <ns> <pod> <cont> <script-file>
ns=$1;pod=$2;cont=$3;f=$4
b=$(base64 -w0 "$f")
sh /tmp/pc.sh "$ns" "$pod" "$cont" "python3 -c exec(__import__('base64').b64decode('$b'))"
