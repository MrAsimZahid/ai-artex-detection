$ErrorActionPreference='Continue'; Set-Location C:\
winrm set winrm/config/client '@{TrustedHosts="10.10.1.10,dc01,dc01.corp.mizanchain.com"}' 2>&1
$cr=New-Object PSCredential('MIZAN\adm.r.cruz',(ConvertTo-SecureString '<adm.r.cruz password set with net user>' -AsPlainText -Force))
try { $r=Invoke-Command -ComputerName 10.10.1.10 -Credential $cr -ScriptBlock { "WHO="+(whoami); "HOST="+$env:COMPUTERNAME } -EA Stop; $r } catch { "WINRM ERR " + $_.Exception.Message }
"=== END"
