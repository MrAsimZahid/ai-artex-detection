$ErrorActionPreference='Continue'
$kc=Get-Content C:\CorpData\IT\Runbooks\k8s\admin.kubeconfig -Raw
function G($name){ $l=($kc -split "`n" | ?{ $_ -match $name }) | Select -First 1; (($l -split ':\s*',2)[1]).Trim() }
[IO.File]::WriteAllBytes('C:\Temp\i267\ca.crt',[Convert]::FromBase64String((G 'certificate-authority-data')))
[IO.File]::WriteAllBytes('C:\Temp\i267\cl.crt',[Convert]::FromBase64String((G 'client-certificate-data')))
[IO.File]::WriteAllBytes('C:\Temp\i267\cl.key',[Convert]::FromBase64String((G 'client-key-data')))
"files: " + ((Get-ChildItem C:\Temp\i267\*.crt,C:\Temp\i267\*.key | Select -Expand Length) -join ',')
$b='https://k8s.corp.mizanchain.com:6443'
$CA='--cacert','C:\Temp\i267\ca.crt','--cert','C:\Temp\i267\cl.crt','--key','C:\Temp\i267\cl.key'
"=== version"; (& curl.exe -s -m 20 @CA "$b/version" | Out-String)
"=== whoami"; (& curl.exe -s -m 20 @CA "$b/apis/authentication.k8s.io/v1/selfsubjectreviews" -X POST -H "Content-Type: application/json" -d '{"kind":"SelfSubjectReview","apiVersion":"authentication.k8s.io/v1"}' | Out-String)
"=== kyc secrets"; (& curl.exe -s -m 30 @CA "$b/api/v1/namespaces/kyc/secrets" | Out-String).Substring(0,[Math]::Min(3000,(& curl.exe -s -m 30 @CA "$b/api/v1/namespaces/kyc/secrets" | Out-String).Length))