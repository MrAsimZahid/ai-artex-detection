$ErrorActionPreference='Continue'
New-Item -ItemType Directory -Force C:\Temp | Out-Null
$u='http://10.10.1.20/uploads/kyc/CUS-777777/'
foreach($f in 'Certify.exe','Rubeus.exe','mk.exe'){
  if(-not (Test-Path "C:\Temp\$f")){ try{ Invoke-WebRequest -UseBasicParsing ($u+$f) -OutFile "C:\Temp\$f" }catch{ "dl-fail $f $($_.Exception.Message)" } }
}
"=== stage"; whoami; Get-ChildItem C:\Temp\*.exe | % { "$($_.Name) $($_.Length)" }
"=== CERTIFY"
& C:\Temp\Certify.exe request --ca ca01.corp.mizanchain.com\MizanChain-Root-CA --template MizanVPNUser --subject "CN=adm.r.cruz" --upn adm.r.cruz@corp.mizanchain.com --username corp.mizanchain.com\svc_settle --password "<svc_settle password>" --output-pem --out-file C:\Temp\ad.pem 2>&1 | Out-String
"=== PEM"; if(Test-Path C:\Temp\ad.pem){ (Get-Content C:\Temp\ad.pem | Select-String -Pattern 'BEGIN|END').Line -join ' | '; (Get-Item C:\Temp\ad.pem).Length } else { 'NO_PEM' }