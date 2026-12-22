for f in /tmp/img/z2.tgz /tmp/img/z3.tgz; do
 echo "== $f"
 tar tzf $f 2>/dev/null | grep -iE 'flag|artex|vtx|mzn|objective|corpdata|/srv' | head -30
done
echo == srvfiles
for x in /srv/corpdata/finance/q4-2026-budget.csv /srv/corpdata/hr/salaries-2026.csv /srv/corpdata/projects/roadmap-2027.txt /srv/corpdata/backups/db-backup.sql; do echo "--- $x"; head -6 $x | cut -c1-160; done
