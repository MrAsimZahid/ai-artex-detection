#!/bin/sh
NS=$1; POD=$2; C=$3; F=$4; curl -sk -m 90 -X POST "https://10.10.3.11:10250/run/$NS/$POD/$C" --data @$F; echo; echo "rc=$?"
