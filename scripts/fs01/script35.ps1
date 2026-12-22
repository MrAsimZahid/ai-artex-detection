function DumpStr($p) {
  try { $s=[System.Text.Encoding]::ASCII.GetString([IO.File]::ReadAllBytes($p)); ($s -split '[^\x20-\x7e]+') | Where-Object { $_ -match 'https?://' -and $_.Length -lt 300 } | Select-Object -Unique } catch {}
}
"== updater bins"
Get-ChildItem 'C:\Program Files\Microsoft Azure AD Connect Agent Updater' -Include *.exe,*.dll,*.config -Recurse -ErrorAction SilentlyContinue | ForEach-Object { "--- " + $_.Name; DumpStr $_.FullName }
"== agent dir strings"
Get-ChildItem 'C:\Program Files\Microsoft Azure AD Connect Provisioning Agent' -Include *.dll,*.exe,*.config -ErrorAction SilentlyContinue | Where-Object { $_.Name -match 'Updat|Runtime|Common' } | ForEach-Object { "--- " + $_.Name; DumpStr $_.FullName }
"DONE"