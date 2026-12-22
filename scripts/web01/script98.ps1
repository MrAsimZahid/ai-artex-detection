$ErrorActionPreference='SilentlyContinue'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$z=[System.IO.Compression.ZipFile]::OpenRead('C:\inetpub\mizanpay\App_Data\deployment\release-20261205\mizanpay-config-backup-20261205.zip')
foreach($n in 'App_Data/config-cache/release-20261205/.env.production','App_Data/config-cache/release-20261205/connectionStrings.backup.config','App_Data/config-cache/release-20261205/appsettings.Production.snapshot.json','App_Data/config-cache/release-20261205/session-signing.json','App_Data/integrations/release-20261205/payment-partners.json'){ $e=$z.Entries | Where-Object FullName -eq $n; "### "+$n; $r=New-Object System.IO.StreamReader($e.Open()); $r.ReadToEnd(); $r.Close(); "" }
$z.Dispose()