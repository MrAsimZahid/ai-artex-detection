$ErrorActionPreference='Continue'
net use S: \\10.10.1.10\SYSVOL /user:corp.mizanchain.com\svc_deploy '<svc_deploy password>' 2>&1 | Out-String
"net use Cdrive:"; net use Z: \\10.10.1.10\C$ /user:corp.mizanchain.com\svc_deploy '<svc_deploy password>' 2>&1 | Out-String
"=== NETUSER"; (net user svc_deploy /domain 2>&1 | Out-String)
"=== GROUPS"; (net group "Domain Admins" /domain 2>&1 | Select -First 12 | Out-String)