$ErrorActionPreference='Continue'
Set-Location C:\
function T($p){ $c=New-Object Net.Sockets.TcpClient; try{ $a=$c.BeginConnect('10.10.1.10',$p,$null,$null); if($a.AsyncWaitHandle.WaitOne(3000) -and $c.Connected){ "TCP $p OK" } else { "TCP $p FAIL" } } catch { "TCP $p ERR" } finally { $c.Close() } }
T 445; T 389; T 636; T 5985; T 88; T 53
"=== NETUSE C$"
net use \\10.10.1.10\C$ /user:MIZAN\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1
"=== DIR"
cmd /c dir \\10.10.1.10\C$\AzureData 2>&1
"=== SYSVOL as svc_deploy"
net use \\10.10.1.10\SYSVOL /user:MIZAN\svc_deploy '<svc_deploy password>' 2>&1
cmd /c dir \\10.10.1.10\SYSVOL 2>&1
"=== SAMR"
cmd /c net user svc_deploy /domain 2>&1 | Select-Object -First 6
"=== LDAP636 bind svc_deploy"
try { $e=New-Object System.DirectoryServices.DirectoryEntry('LDAP://10.10.1.10:636','MIZAN\svc_deploy','<svc_deploy password>'); "DN=" + $e.Name; $s=New-Object System.DirectoryServices.DirectorySearcher($e); $s.Filter='(sAMAccountName=svc_deploy)'; $r=$s.FindOne(); "BIND636 OK " + $r.Properties['distinguishedName'] } catch { "BIND636 ERR " + $_.Exception.Message }
"=== LDAP389 bind svc_deploy"
try { $e2=New-Object System.DirectoryServices.DirectoryEntry('LDAP://10.10.1.10:389','MIZAN\svc_deploy','<svc_deploy password>'); $x=$e2.NativeObject; "BIND389 OK" } catch { "BIND389 ERR " + $_.Exception.Message }
"=== END"
