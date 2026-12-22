$ErrorActionPreference='Continue'
"=== PORTS"; foreach($p in 5985,5986,135){ "p$p=" + (Test-NetConnection 10.10.1.10 -Port $p -WarningAction SilentlyContinue).TcpTestSucceeded }
"=== WINRM"
$sec=ConvertTo-SecureString '<svc_settle password>' -AsPlainText -Force
$cr=New-Object System.Management.Automation.PSCredential('corp.mizanchain.com\svc_settle',$sec)
try { $o = Invoke-Command -ComputerName 10.10.1.10 -Credential $cr -Authentication Negotiate -ScriptBlock { whoami; hostname } -ErrorAction Stop 2>&1 | Out-String; $o } catch { "ICERR: " + $_.Exception.Message }
"=== WINRS"
(cmd /c "winrs -r:dc01.corp.mizanchain.com -u:corp.mizanchain.com\svc_settle -p:<svc_settle password> whoami" 2>&1 | Out-String)
"=== IPC"
net use \\10.10.1.10\IPC$ /user:corp.mizanchain.com\svc_settle '<svc_settle password>' 2>&1 | Out-String
net use R: \\10.10.1.10\artx /user:corp.mizanchain.com\svc_settle '<svc_settle password>' 2>&1 | Out-String
"R:"; (Get-ChildItem R:\ -ErrorAction Continue 2>&1 | Select -First 5 | Out-String)
"ADMIN$"; (net use A: \\10.10.1.10\ADMIN$ /user:corp.mizanchain.com\svc_settle '<svc_settle password>' 2>&1 | Out-String)