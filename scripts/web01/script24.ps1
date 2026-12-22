$ErrorActionPreference='Continue'; Set-Location C:\
function T($p){ $c=New-Object Net.Sockets.TcpClient; try{ $a=$c.BeginConnect('10.10.1.10',$p,$null,$null); if($a.AsyncWaitHandle.WaitOne(2500) -and $c.Connected){ "TCP $p OK" } else { "TCP $p FAIL" } } catch { "TCP $p ERR" } finally { $c.Close() } }
T 445; T 135; T 5985; T 5986; T 3389; T 88; T 53; T 389; T 636
net use \\10.10.1.10\C$ /user:MIZAN\adm.r.cruz '<adm.r.cruz password set with net user>' | Out-Null
"=== SC query"
cmd /c sc \\10.10.1.10 query | Select-Object -First 5
"=== WINRM"
try { $r=Invoke-Command -ComputerName 10.10.1.10 -Credential (New-Object PSCredential('MIZAN\adm.r.cruz',(ConvertTo-SecureString '<adm.r.cruz password set with net user>' -AsPlainText -Force))) -ScriptBlock { whoami } -EA Stop; "WINRM OK $r" } catch { "WINRM ERR " + $_.Exception.Message }
"=== IMDS from dc01 via winrm"
"=== END"
