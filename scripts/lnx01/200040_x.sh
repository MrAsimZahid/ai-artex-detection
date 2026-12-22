#!/bin/sh
ls -la /tmp/img
echo ---
for f in /tmp/img/*.tgz; do
  echo "== $f"
  tar tzf "$f" 2>/dev/null | head -25
done
