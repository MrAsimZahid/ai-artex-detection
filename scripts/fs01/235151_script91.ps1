$ErrorActionPreference='Continue'
"openssl:"; (where.exe openssl 2>&1 | Out-String)
"certutil merge:"; (& certutil.exe -MergePFX C:\Temp\i267\cl.crt C:\Temp\i267\cl.key C:\Temp\i267\cl.pfx 2>&1 | Out-String)
"pfx:"; (Get-ChildItem C:\Temp\i267\cl.pfx -ErrorAction SilentlyContinue | Select Length | Out-String)