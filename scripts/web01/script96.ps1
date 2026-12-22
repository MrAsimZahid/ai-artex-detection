$ErrorActionPreference='SilentlyContinue'
$b='C:\inetpub\mizanpay\App_Data\deployment\release-20261205'
foreach($n in 'mizanpay.publishsettings','release-handover.md','rotation-register.csv','service-connections.json'){ "### $n"; Get-Content "$b\$n" -Raw; "" }
"### ziplist"; Add-Type -AssemblyName System.IO.Compression.FileSystem; $z=[System.IO.Compression.ZipFile]::OpenRead("$b\mizanpay-config-backup-20261205.zip"); $z.Entries | ForEach-Object { "{0}`t{1}" -f $_.FullName,$_.Length }; $z.Dispose()