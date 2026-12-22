$ErrorActionPreference='Continue'
try{ New-SmbMapping -LocalPath 'R:' -RemotePath '\\127.0.0.1\Projects' -UserName 'corp.mizanchain.com\svc_settle' -Password '<svc_settle password>' -Persistent $false -ErrorAction Stop | Out-Null; "Proj map OK"; (Get-ChildItem 'R:\Customer_Analytics' -Force | Select Name,Length | Out-String) }catch{ "ERR "+$_.Exception.Message }
"--- first lines of CRM export via SMB"
try{ (Get-Content 'R:\Customer_Analytics\CRM_Export_Active_Customers_2026-11.csv' -TotalCount 3 | Out-String) }catch{ "RERR "+$_.Exception.Message }