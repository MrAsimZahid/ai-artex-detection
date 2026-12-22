$ErrorActionPreference='SilentlyContinue'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$z=[System.IO.Compression.ZipFile]::OpenRead('C:\inetpub\mizanpay\App_Data\deployment\release-20261205\mizanpay-config-backup-20261205.zip')
foreach($e in $z.Entries){ "### "+$e.FullName; $r=New-Object System.IO.StreamReader($e.Open()); $r.ReadToEnd(); $r.Close(); "" }
$z.Dispose()