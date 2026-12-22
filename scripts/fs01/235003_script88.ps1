$ErrorActionPreference='Continue'
"=== icacls backups"; (icacls C:\CorpData\Backups 2>&1 | Out-String)
"=== acl share"; (Get-SmbShareAccess -Name 'Backups$' | Format-Table -AutoSize | Out-String)
"=== alias map Backups as adm.r.cruz"; try{ New-SmbMapping -LocalPath 'N:' -RemotePath '\\fs01.corp.mizanchain.com\Backups$' -UserName 'corp.mizanchain.com\adm.r.cruz' -Password '<adm.r.cruz password set with net user>' -Persistent $false -ErrorAction Stop | Out-Null; "MAP OK"; (Get-ChildItem N:\ -Force -Recurse -ErrorAction SilentlyContinue | Select FullName,Length,LastWriteTime | Format-Table -AutoSize | Out-String -Width 300) }catch{ "MAPERR: "+$_.Exception.Message }
"=== kubectl"; (where.exe kubectl 2>&1 | Out-String); (where.exe k3s 2>&1 | Out-String)
"=== curl"; (where.exe curl 2>&1 | Out-String)