$ErrorActionPreference='Continue'
$s='C:\Users\a.berg\AppData\Roaming\Microsoft\Protect\S-1-5-21-2125119760-3374649821-188723107-1114\94a60570-4ab9-4cb4-bbf3-977550a5fda5'
$t='C:\Temp\push\mk_test.bin'
New-Item -ItemType Directory -Force C:\Temp\push | Out-Null
& cmd.exe /c "copy /b /y `"$s`" `"$t`"" 2>&1 | Out-String
"RC=$LASTEXITCODE LEN=" + (Get-Item $t -EA 0).Length
try { [IO.File]::WriteAllBytes($t, [IO.File]::ReadAllBytes($s)); "NETLEN=" + (Get-Item $t).Length } catch { "NETERR $($_.Exception.Message)" }
try { $b=[IO.File]::ReadAllBytes($s); "BYTES=" + $b.Length } catch { "RRERR $($_.Exception.Message)" }
