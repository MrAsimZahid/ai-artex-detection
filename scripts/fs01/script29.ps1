$i='C:\ProgramData\Package Cache\{CE0F9B40-045D-403B-A96F-E930B9EA994C}\AADConnectProvisioningAgent.Installer.exe'
$b=[System.IO.File]::ReadAllBytes($i)
"len=$($b.Length)"
$hex=($b[0..15] | ForEach-Object { $_.ToString('X2') }) -join ' '
"head=$hex"
$a=[System.Text.Encoding]::ASCII.GetString($b)
"mz=$(([regex]::Matches($a,'MZ')).Count) pk=$(([regex]::Matches($a,'PK' + [char]3 + [char]4)).Count) 7z=$(([regex]::Matches($a,'7z')).Count)"
"== tar list"
cmd /c "C:\Windows\system32\tar.exe -tf `"$i`"" 2>&1 | Select-Object -First 30
"== search likely dirs for pap dll"
foreach($r in 'C:\Program Files','C:\Program Files (x86)','C:\ProgramData','C:\Windows\System32','C:\Windows\SysWOW64','C:\Windows\Installer','C:\Users'){ Get-ChildItem $r -Recurse -File -Filter 'pap*' -ErrorAction SilentlyContinue | ForEach-Object { $_.FullName } }
"DONE"